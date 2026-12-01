Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1396F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SjHVntYO;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B3VaiFr0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Zv65PsLuVay/r5+HAgw7mX5CNnYXOE2oU2BuiwY3sJQ=; b=SjHVntYOvSZVS2Lf5jEsc2shUK
	Ie9xLHhbwgp2kgG1BALelbeW6kFlQMreEtor40NowPlokvUcT2psXcxO3vEF4lJKICgCcQoN/vH/t
	gOTRUwexI4vvygCHCc9SMP39EcFL2rJ9Zo7q8LxPzUHR4Q6NS8bHXrTIYa8WtSGeJ2U8l18LFXJ24
	3BDD6H9Ab308qKXBpIyqk0oW6mhsoFdoCb2hVAbYnOebe5TdmFqK/mi1i9gRqaD5tKYBmIalt1iud
	a5G8zTQn9ROeygV/ZiJw2672hO3tAcIiU1yQW+EpQBFJbU7aYpdLJ8nvAv6Xlzy0CLw6Blnez2BU1
	u8OeNzdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPN8-00000008TJZ-03BF;
	Tue, 01 Dec 2026 15:02:24 +0000
Received: from mail-lj1-x245.google.com ([2a00:1450:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPN0-00000008TDu-1BF9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:02:20 +0000
Received: by mail-lj1-x245.google.com with SMTP id 38308e7fff4ca-3ab36a71c66so43411381fa.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137331; x=1796742131; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zv65PsLuVay/r5+HAgw7mX5CNnYXOE2oU2BuiwY3sJQ=;
        b=B3VaiFr08/NpHYKzwqaCIUPhf4AgduDY++tM328b3dLdxmrkuDCP8e4m3fm4xq7IOI
         6/WDL/NMLs65+tI1lcfAbB42Wj483gnnYfrDDl/7Nv98DrbflK3f1GHcARXyHmyK5xnK
         9iF3fqxh91+Xk7YUGDLSmTsj5IDp2iRoGHAihkoR+fC3H5tYDhxkZhsg1qFzF9HXYL0P
         5v62tu3E925PISVrlo/ZnkvKxslwLp/6Ui7IBbX5OwsQoe+2skV66rGa8xVyxgsvxvVW
         smSoKLUJMJh1WAH0FWkoxOR4PdeBxRlCebmHfjs9xXKZou+l8Sa75TNCewJJs7fMUa5J
         nSVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137331; x=1796742131;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zv65PsLuVay/r5+HAgw7mX5CNnYXOE2oU2BuiwY3sJQ=;
        b=yh/KLfUOLsEstcedreLmCoc/d3lCGPo6LmGaH4/jxSJzGuTPlpEnLqEY87Jz19ZtG4
         G3Dz+MipxN4NeSHRsLfpVMlOfIKOy2kHt2uQJoIzm175U4MCcOrEQ/8odW6jvx/MyU1h
         XwkS9p7unYtQcfT07zZioqi3Vsk8d44duCe3GXaBq5gnqa3s9fZdHWw+6CN9rqejBmod
         lpl9gKKq5qrlfQ36Vsk+tYe1rmPlp5/WzV4n0W9BnpRuQPfY7OE2KiA3R5J1nGT0JAoK
         /GtkzKk8gTAKPwvV2nO1HMAEKNQZD3q3TSm/KpIDsQhjKrOX8b6e5pe0SiNiCbwmZ153
         rJsw==
X-Forwarded-Encrypted: i=1; AL+hErGQUFaSdF6Dken1/FgryWwIpxJrtRxhX06Ye4A1jf+jcQJyHTY/rRvsZDFc9rlt1kSO58IWyOGroE4AJUPuMsYE@lists.infradead.org
X-Gm-Message-State: APuU4Z84kiZ++0LjrW+x09mrF/lQF5wpC8SGT8uTwl07oG9HrW/Sjq12
	oTSYAGewKIBPGxvTlVI4pFcvHNBX9X6C2ROtJWtnlREdylH/m3DwnrfrKYO5v1kkIZ3q4lfC199
	o+A==
X-Received: from ejbq22.prod.google.com ([2002:a17:906:3616:b0:c31:98e2:b157])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:c113:b0:c46:7645:861
 with SMTP id a640c23a62f3a-c513a3a7228mr3024816366b.7.1796137294075; Tue, 01
 Dec 2026 07:01:34 -0800 (PST)
Date: Tue, 01 Dec 2026 16:00:55 +0100
In-Reply-To: <20261201-mte-page-optim-v1-0-322b9e4096c7@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-mte-page-optim-v1-0-322b9e4096c7@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-optim-v1-4-322b9e4096c7@google.com>
Subject: [PATCH 4/5] arm64: cpufeature: Add cpucap for DCZID_EL0.DZP
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_070214_345296_26476219 
X-CRM114-Status: GOOD (  14.33  )
X-Spam-Score: -9.5 (---------)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the use of static branches on a system-wide CPU capability
matching a (sanitized) DCZID_EL0.DZP by introducing ARM64_HAS_DC_ZVA.

Note that the architecture does not guarantee this field to be constant
(EL2 can alter it for EL1, and EL1 for EL0) but it seems impossible to
me to have a well-behaved system using DZP-dependent instructions under
conditions where the bit flips dynamically as the check MRS DCZID_EL0
followed by DC *VA is inherently TOCTOU-prone. If EL2 lets Linux boot
with DZP=3D0 and then decides to set it, it must emulate the instructions.

Also note that the polarity of the capability means that instructions
patched with this cpucap default to an always-valid fallback e.g. STZGM
instead of DC GZVA. Similarly, heterogeneous systems with differing DZP
values get sanitized to not having the capability.

Cc: Marc Zyngier <maz@kernel.org>
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/kernel/cpufeature.c | 14 ++++++++++++++
 arch/arm64/tools/cpucaps       |  1 +
 2 files changed, 15 insertions(+)

diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.=
c
index e817d49037a6..09302f5ebc91 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2424,6 +2424,13 @@ test_has_gicv5_legacy(const struct arm64_cpu_capabil=
ities *entry, int scope)
 	return !!(read_sysreg_s(SYS_ICC_IDR0_EL1) & ICC_IDR0_EL1_GCIE_LEGACY);
 }
=20
+static bool has_dc_zva(const struct arm64_cpu_capabilities *entry, int sco=
pe)
+{
+	u64 dczid =3D read_scoped_sysreg(entry, scope);
+
+	return !SYS_FIELD_GET(DCZID_EL0, DZP, dczid);
+}
+
 static const struct arm64_cpu_capabilities arm64_features[] =3D {
 	{
 		.capability =3D ARM64_ALWAYS_BOOT,
@@ -2619,6 +2626,13 @@ static const struct arm64_cpu_capabilities arm64_fea=
tures[] =3D {
 		ARM64_CPUID_FIELDS(ID_AA64PFR0_EL1, AMU, IMP)
 	},
 #endif /* CONFIG_ARM64_AMU_EXTN */
+	{
+		.desc =3D "Data cache zero by VA permitted (DCZID_EL0.DZP =3D=3D 0)",
+		.capability =3D ARM64_HAS_DC_ZVA,
+		.type =3D ARM64_CPUCAP_SYSTEM_FEATURE,
+		.sys_reg =3D SYS_DCZID_EL0,
+		.matches =3D has_dc_zva,
+	},
 	{
 		.desc =3D "Data cache clean to the PoU not required for I/D coherence",
 		.capability =3D ARM64_HAS_CACHE_IDC,
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index 51f5683374b0..283cc1c8fbe6 100644
--- a/arch/arm64/tools/cpucaps
+++ b/arch/arm64/tools/cpucaps
@@ -21,6 +21,7 @@ HAS_CNP
 HAS_CRC32
 HAS_DCPODP
 HAS_DCPOP
+HAS_DC_ZVA
 HAS_DIT
 HAS_E0PD
 HAS_ECV

--=20
2.56.1.839.g22a8290db9-goog


