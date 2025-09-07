export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type Database = {
  // Allows to automatically instantiate createClient with right options
  // instead of createClient<Database, { PostgrestVersion: 'XX' }>(URL, KEY)
  __InternalSupabase: {
    PostgrestVersion: "13.0.4"
  }
  public: {
    Tables: {
      appointments: {
        Row: {
          appointment_date: string
          appointment_status: Database["public"]["Enums"]["appointment_status_type"]
          created_at: string | null
          end_time: string | null
          id: number
          patient_id: number
          provider_id: number
          reason_for_visit: string
          start_time: string | null
          updated_at: string | null
        }
        Insert: {
          appointment_date: string
          appointment_status: Database["public"]["Enums"]["appointment_status_type"]
          created_at?: string | null
          end_time?: string | null
          id?: never
          patient_id: number
          provider_id: number
          reason_for_visit: string
          start_time?: string | null
          updated_at?: string | null
        }
        Update: {
          appointment_date?: string
          appointment_status?: Database["public"]["Enums"]["appointment_status_type"]
          created_at?: string | null
          end_time?: string | null
          id?: never
          patient_id?: number
          provider_id?: number
          reason_for_visit?: string
          start_time?: string | null
          updated_at?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "appointments_patient_key"
            columns: ["patient_id"]
            isOneToOne: false
            referencedRelation: "patients"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "appointments_provider_key"
            columns: ["provider_id"]
            isOneToOne: false
            referencedRelation: "providers"
            referencedColumns: ["id"]
          },
        ]
      }
      consultations: {
        Row: {
          date_of_consultation: string
          id: number
          patient_id: number
          provider_id: number
          reason: string
        }
        Insert: {
          date_of_consultation: string
          id?: never
          patient_id: number
          provider_id: number
          reason: string
        }
        Update: {
          date_of_consultation?: string
          id?: never
          patient_id?: number
          provider_id?: number
          reason?: string
        }
        Relationships: [
          {
            foreignKeyName: "consultations_patient_key"
            columns: ["patient_id"]
            isOneToOne: false
            referencedRelation: "patients"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "consultations_provider_key"
            columns: ["provider_id"]
            isOneToOne: false
            referencedRelation: "providers"
            referencedColumns: ["id"]
          },
        ]
      }
      insurance_providers: {
        Row: {
          address: Database["public"]["CompositeTypes"]["address_type"]
          id: number
          phone_number: string
          provider_name: string
        }
        Insert: {
          address: Database["public"]["CompositeTypes"]["address_type"]
          id?: never
          phone_number: string
          provider_name: string
        }
        Update: {
          address?: Database["public"]["CompositeTypes"]["address_type"]
          id?: never
          phone_number?: string
          provider_name?: string
        }
        Relationships: []
      }
      medical_procedures: {
        Row: {
          id: number
          procedure_date: string
          procedure_name: string
          record_id: number
        }
        Insert: {
          id?: never
          procedure_date: string
          procedure_name: string
          record_id: number
        }
        Update: {
          id?: never
          procedure_date?: string
          procedure_name?: string
          record_id?: number
        }
        Relationships: [
          {
            foreignKeyName: "procedure_record_key"
            columns: ["record_id"]
            isOneToOne: false
            referencedRelation: "medical_records"
            referencedColumns: ["id"]
          },
        ]
      }
      medical_records: {
        Row: {
          appointment_id: number
          diagnosis: string
          id: number
          notes: string
          patient_id: number
          treatment: string
        }
        Insert: {
          appointment_id: number
          diagnosis: string
          id?: never
          notes: string
          patient_id: number
          treatment: string
        }
        Update: {
          appointment_id?: number
          diagnosis?: string
          id?: never
          notes?: string
          patient_id?: number
          treatment?: string
        }
        Relationships: [
          {
            foreignKeyName: "records_appointment_key"
            columns: ["appointment_id"]
            isOneToOne: false
            referencedRelation: "appointments"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "records_patient_key"
            columns: ["patient_id"]
            isOneToOne: false
            referencedRelation: "patients"
            referencedColumns: ["id"]
          },
        ]
      }
      medications: {
        Row: {
          id: number
          medication_name: string
          medication_type: string
        }
        Insert: {
          id?: never
          medication_name: string
          medication_type: string
        }
        Update: {
          id?: never
          medication_name?: string
          medication_type?: string
        }
        Relationships: []
      }
      patient_insurance: {
        Row: {
          effective_date: string
          expiration_date: string
          id: number
          patient_id: number
          policy_number: string | null
          provider_id: number
        }
        Insert: {
          effective_date: string
          expiration_date: string
          id?: never
          patient_id: number
          policy_number?: string | null
          provider_id: number
        }
        Update: {
          effective_date?: string
          expiration_date?: string
          id?: never
          patient_id?: number
          policy_number?: string | null
          provider_id?: number
        }
        Relationships: [
          {
            foreignKeyName: "patient_insurance_patient_key"
            columns: ["patient_id"]
            isOneToOne: false
            referencedRelation: "patients"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "patient_insurance_provider_key"
            columns: ["provider_id"]
            isOneToOne: false
            referencedRelation: "insurance_providers"
            referencedColumns: ["id"]
          },
        ]
      }
      patients: {
        Row: {
          address: Database["public"]["CompositeTypes"]["address_type"]
          age: number | null
          created_at: string | null
          date_of_birth: string
          emergency_contact: Database["public"]["CompositeTypes"]["emergency_contact_type"]
          full_name: Database["public"]["CompositeTypes"]["full_name_type"]
          gender: Database["public"]["Enums"]["gender_type"]
          id: number
          insurance_info: string | null
          updated_at: string | null
          user_id: string | null
        }
        Insert: {
          address: Database["public"]["CompositeTypes"]["address_type"]
          age?: number | null
          created_at?: string | null
          date_of_birth: string
          emergency_contact: Database["public"]["CompositeTypes"]["emergency_contact_type"]
          full_name: Database["public"]["CompositeTypes"]["full_name_type"]
          gender: Database["public"]["Enums"]["gender_type"]
          id?: never
          insurance_info?: string | null
          updated_at?: string | null
          user_id?: string | null
        }
        Update: {
          address?: Database["public"]["CompositeTypes"]["address_type"]
          age?: number | null
          created_at?: string | null
          date_of_birth?: string
          emergency_contact?: Database["public"]["CompositeTypes"]["emergency_contact_type"]
          full_name?: Database["public"]["CompositeTypes"]["full_name_type"]
          gender?: Database["public"]["Enums"]["gender_type"]
          id?: never
          insurance_info?: string | null
          updated_at?: string | null
          user_id?: string | null
        }
        Relationships: []
      }
      prescriptions: {
        Row: {
          dosage: string
          duration: unknown
          id: number
          medication_id: number
          patient_id: number
          record_id: number
        }
        Insert: {
          dosage: string
          duration: unknown
          id?: never
          medication_id: number
          patient_id: number
          record_id: number
        }
        Update: {
          dosage?: string
          duration?: unknown
          id?: never
          medication_id?: number
          patient_id?: number
          record_id?: number
        }
        Relationships: [
          {
            foreignKeyName: "prescriptions_medication_key"
            columns: ["medication_id"]
            isOneToOne: false
            referencedRelation: "medications"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "prescriptions_patient_key"
            columns: ["patient_id"]
            isOneToOne: false
            referencedRelation: "patients"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "prescriptions_record_key"
            columns: ["record_id"]
            isOneToOne: false
            referencedRelation: "medical_records"
            referencedColumns: ["id"]
          },
        ]
      }
      provider_schedules: {
        Row: {
          day_of_week: string
          end_time: string
          id: number
          provider_id: number
          start_time: string
        }
        Insert: {
          day_of_week: string
          end_time: string
          id?: never
          provider_id: number
          start_time: string
        }
        Update: {
          day_of_week?: string
          end_time?: string
          id?: never
          provider_id?: number
          start_time?: string
        }
        Relationships: [
          {
            foreignKeyName: "schedules_provider_key"
            columns: ["provider_id"]
            isOneToOne: false
            referencedRelation: "providers"
            referencedColumns: ["id"]
          },
        ]
      }
      providers: {
        Row: {
          full_name: Database["public"]["CompositeTypes"]["full_name_type"]
          id: number
          schedule: string | null
          specialization: string
          user_id: string | null
        }
        Insert: {
          full_name: Database["public"]["CompositeTypes"]["full_name_type"]
          id?: never
          schedule?: string | null
          specialization: string
          user_id?: string | null
        }
        Update: {
          full_name?: Database["public"]["CompositeTypes"]["full_name_type"]
          id?: never
          schedule?: string | null
          specialization?: string
          user_id?: string | null
        }
        Relationships: []
      }
      referrals: {
        Row: {
          id: number
          patient_id: number
          reason: string
          referral_date: string
          referred_provider_id: number
          referring_provider_id: number
        }
        Insert: {
          id?: never
          patient_id: number
          reason: string
          referral_date: string
          referred_provider_id: number
          referring_provider_id: number
        }
        Update: {
          id?: never
          patient_id?: number
          reason?: string
          referral_date?: string
          referred_provider_id?: number
          referring_provider_id?: number
        }
        Relationships: [
          {
            foreignKeyName: "referrals_patient_key"
            columns: ["patient_id"]
            isOneToOne: false
            referencedRelation: "patients"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "referrals_referred_provider_key"
            columns: ["referred_provider_id"]
            isOneToOne: false
            referencedRelation: "providers"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "referrals_referring_provider_key"
            columns: ["referring_provider_id"]
            isOneToOne: false
            referencedRelation: "providers"
            referencedColumns: ["id"]
          },
        ]
      }
      surgeries: {
        Row: {
          id: number
          notes: string
          patient_id: number
          provider_id: number
          record_id: number
          surgery_date: string
          surgery_type: string
        }
        Insert: {
          id?: never
          notes: string
          patient_id: number
          provider_id: number
          record_id: number
          surgery_date: string
          surgery_type: string
        }
        Update: {
          id?: never
          notes?: string
          patient_id?: number
          provider_id?: number
          record_id?: number
          surgery_date?: string
          surgery_type?: string
        }
        Relationships: [
          {
            foreignKeyName: "surgeries_patient_key"
            columns: ["patient_id"]
            isOneToOne: false
            referencedRelation: "patients"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "surgeries_provider_key"
            columns: ["provider_id"]
            isOneToOne: false
            referencedRelation: "providers"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "surgeries_record_key"
            columns: ["record_id"]
            isOneToOne: false
            referencedRelation: "medical_records"
            referencedColumns: ["id"]
          },
        ]
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      [_ in never]: never
    }
    Enums: {
      appointment_status_type:
        | "active"
        | "cancelled"
        | "rescheduled"
        | "completed"
      gender_type: "Male" | "Female" | "Other"
      payment_status_type: "pending" | "fulfilled" | "unfulfilled"
    }
    CompositeTypes: {
      address_type: {
        streeta: string | null
        streetb: string | null
        city: string | null
        state_abbreviation: string | null
        zip_code: string | null
      }
      emergency_contact_type: {
        first_name: string | null
        last_name: string | null
        phone: string | null
      }
      full_name_type: {
        first_name: string | null
        middle_name: string | null
        last_name: string | null
      }
    }
  }
}

type DatabaseWithoutInternals = Omit<Database, "__InternalSupabase">

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, "public">]

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] &
        DefaultSchema["Views"])
    ? (DefaultSchema["Tables"] &
        DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R
      }
      ? R
      : never
    : never

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I
      }
      ? I
      : never
    : never

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U
      }
      ? U
      : never
    : never

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    | keyof DefaultSchema["Enums"]
    | { schema: keyof DatabaseWithoutInternals },
  EnumName extends DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never = never,
> = DefaultSchemaEnumNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
    ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
    : never

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never = never,
> = PublicCompositeTypeNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
    ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
    : never

export const Constants = {
  public: {
    Enums: {
      appointment_status_type: [
        "active",
        "cancelled",
        "rescheduled",
        "completed",
      ],
      gender_type: ["Male", "Female", "Other"],
      payment_status_type: ["pending", "fulfilled", "unfulfilled"],
    },
  },
} as const
