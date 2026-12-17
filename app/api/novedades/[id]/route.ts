import { NextRequest, NextResponse } from "next/server";
import { z } from "zod";
import { prisma } from "@/lib/db";
import { requireAdmin } from "@/lib/auth";
import { fechaDeFormulario } from "@/lib/novedades";

const schema = z.object({
  badge: z.string().trim().min(1),
  titulo: z.string().trim().min(2),
  descripcion: z.string().trim().min(2),
  fotoUrl: z.string().trim().nullable().optional().or(z.literal("")),
  ctaTexto: z.string().trim().min(1),
  ctaUrl: z.string().trim().optional().or(z.literal("")),
  cta2Texto: z.string().trim().nullable().optional().or(z.literal("")),
  cta2Url: z.string().trim().nullable().optional().or(z.literal("")),
  afiche: z.boolean().optional(),
  activo: z.boolean(),
  orden: z.number().int(),
  fechaInicio: z.string().trim().nullable().optional(),
  fechaFin: z.string().trim().nullable().optional(),
});

export async function PUT(request: NextRequest, { params }: { params: Promise<{ id: string }> }) {
  const denied = await requireAdmin();
  if (denied) return denied;

  const { id } = await params;
  const body = await request.json().catch(() => null);
  const parsed = schema.safeParse(body);
  if (!parsed.success) {
    return NextResponse.json({ error: parsed.error.issues[0]?.message ?? "Datos inválidos" }, { status: 400 });
  }

  const data = parsed.data;
  const novedad = await prisma.novedad.update({
    where: { id },
    data: {
      ...data,
      fotoUrl: data.fotoUrl || null,
      ctaUrl: data.ctaUrl || null,
      cta2Texto: data.cta2Texto || null,
      cta2Url: data.cta2Url || null,
      // Si no se envían las fechas (por ejemplo, al activar o desactivar), se conservan las que ya tiene.
      ...(data.fechaInicio !== undefined ? { fechaInicio: fechaDeFormulario(data.fechaInicio) } : {}),
      ...(data.fechaFin !== undefined ? { fechaFin: fechaDeFormulario(data.fechaFin, true) } : {}),
    },
  });
  return NextResponse.json({ novedad });
}

export async function DELETE(_request: NextRequest, { params }: { params: Promise<{ id: string }> }) {
  const denied = await requireAdmin();
  if (denied) return denied;

  const { id } = await params;
  await prisma.novedad.delete({ where: { id } }).catch(() => null);
  return NextResponse.json({ ok: true });
}
