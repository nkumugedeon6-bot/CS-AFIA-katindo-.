import React from "react";

export function Emblem({ className = "h-12 w-12", priority = false }: { className?: string; priority?: boolean }) {
  return (
    <div className={}>
      <span className="text-amber-800 font-bold text-xs text-center leading-none tracking-tight">
        CAC<br/>RDC
      </span>
    </div>
  );
}