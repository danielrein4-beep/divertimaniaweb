import { NextRequest, NextResponse } from "next/server";
import { z } from "zod";
import { prisma } from "@/lib/db";
import { requireAdmin } from "@/lib/auth";
import { fechaDeFormulario } from "@/lib/novedades";

export async function GET() {
  const novedades = await prisma.novedad.findMany({ orderBy: { orden: "asc" } });
  return NextResponse.json({ novedades });
}

const schema = z.object({
  badge: z.string().trim().min(1),
  titulo: z.string().trim().min(2),
  descripcion: z.string().trim().min(2),
  fotoUrl: z.string().trim().nullable().optional().or(z.literal("")),
  ctaTexto: z.string().trim().min(1).default("Consultar disponibilidad"),
  ctaUrl: z.string().trim().optional().or(z.literal("")),
  cta2Texto: z.string().trim().nullable().optional().or(z.literal("")),
  cta2Url: z.string().trim().nullable().optional().or(z.literal("")),
  afiche: z.boolean().default(false),
  activo: z.boolean().default(true),
  orden: z.number().int().default(0),
  // Desde cuándo y hasta cuándo se muestra en el Inicio (vacío = sin límite).
  fechaInicio: z.string().trim().nullable().optional(),
  fechaFin: z.string().trim().nullable().optional(),
});

export async function POST(request: NextRequest) {
  const denied = await requireAdmin();
  if (denied) return denied;

  const body = await request.json().catch(() => null);
  const parsed = schema.safeParse(body);
  if (!parsed.success) {
    return NextResponse.json({ error: parsed.error.issues[0]?.message ?? "Datos inválidos" }, { status: 400 });
  }

  const data = parsed.data;
  const novedad = await prisma.novedad.create({
    data: {
      ...data,
      fotoUrl: data.fotoUrl || null,
      ctaUrl: data.ctaUrl || null,
      cta2Texto: data.cta2Texto || null,
      cta2Url: data.cta2Url || null,
      fechaInicio: fechaDeFormulario(data.fechaInicio),
      fechaFin: fechaDeFormulario(data.fechaFin, true),
    },
  });
  return NextResponse.json({ novedad }, { status: 201 });
}
