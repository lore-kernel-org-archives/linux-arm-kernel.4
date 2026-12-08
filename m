Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F074D606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qgErauKd;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TDMFkfBk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pzaAEYTp8MnPOMoFkrO5sthLDeSCv5WNSsxD9QnZxHk=; b=qgErauKdsfArgCxVf8jswlrITf
	EJlWNkN3kxiS4/3U/cZgbkVkwCoP2LdT+EA/CqbYQpgNVud2IbfhkgOSVE0rzPr+uf5uqENCJd5gt
	17r7NCR1Lgm7RVY1gdVz2WYoshsAu3i6gpz0RxWtB36O1YkK8tN/Oz+KC78nAEpGAkiSUbg+/YCPK
	NuF2+sFvvDerJyh2KpZ+83tRzbsK3fzvjVwa0Cpa4mXvxAdbIIJu8k1RKLZYZ79jaMJveYgjVD4Ib
	jMsrVZJnq7lexfdjTunVwWN2kVPFCiusxHwlnndxjlAFalPWWcbVmMQfzKy9V+PKuTvQJ9A2Ws0HA
	nnKD3pyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawhr-00000009Kfd-21es;
	Tue, 08 Dec 2026 15:02:15 +0000
Received: from mail-wm1-x346.google.com ([2a00:1450:4864:20::346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawgz-00000009KY1-2bIR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:01:23 +0000
Received: by mail-wm1-x346.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so35905085e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796742061; x=1797346861; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pzaAEYTp8MnPOMoFkrO5sthLDeSCv5WNSsxD9QnZxHk=;
        b=TDMFkfBkFVLpBstUTwaZw+ioloa0pc3KuibWGRUh7uzu/jRgj20zpHjrU58CSZWJ/g
         7t2XBWSd8jLgHBr8KwGvWNkMkKj7b/FDvGwp9Ops6IOwn5d93fBY0t9bCFT+kt5gvwvx
         eJbd/jwJnmy0T7tcrgtDmt/KekakVaR7zPtGjznfHcQZIDq1X9RyggVOZgctrLvYeNvZ
         qXoeS52l8ARQGP8+Z80pszfVvlSqqvxoLQUj7cIPIej/mnh7U5etdurSGwgVV6aCoc1W
         mz69jbDkHMBXRV7u5LJ4loaJEOUvGjX20aAbOQKrCEniGPcKqqXRFMTHmuiRGK0C11W2
         OxHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742061; x=1797346861;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pzaAEYTp8MnPOMoFkrO5sthLDeSCv5WNSsxD9QnZxHk=;
        b=sMeICtlnoz6JTYs/wgue98HuB3eQdbOKO54eZJfG1Ew/7uHRaCVypzy5D+5FUX1fZF
         ctu9iDBvUQeVXAX0R/vhLX2dqI1msTTVz43Z604IZLPuJMXZ9mKaJn0A+dEeEPNNtzL+
         7/maHJlogqSGSrMeiKAya+hE9dHSqqqO8QRnu7KpKWNBAoiAcPyLsFbQyL0lgM0atOp1
         e2aF1zzPBANB4BjD9zLI3ukVuVE3xwwX8ZM/cOhH9T/ZrXlrxWJ540sPyjfMiSfK5SQD
         9z888BeXuOUlbhMt1YjtWhjlqr0/pvrE6kYYDN1j02vOtRa2enLyQSNTvD4mvtzavi1a
         deoA==
X-Gm-Message-State: APuU4Z8aV3xE/RmGuY1XKcsKvRBIfpxHNSC64FVZIwO2v3ttvIoZu6vw
	cM3sS9B1OZwtvgCyrZwt1bYhmr8S/kBqnamoj5DQOYlAp75dQmLfuBBCWyALt7bcy0EvxOyXldz
	2/Q==
X-Received: from wrnv6.prod.google.com ([2002:adf:ebc6:0:b0:4d0:dad8:47f6])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600d:650f:20b0:4bb:f744:73d5
 with SMTP id 5b1f17b1804b1-4bbf74473d9mr118010645e9.18.1796742060562; Tue, 08
 Dec 2026 07:01:00 -0800 (PST)
Date: Tue, 08 Dec 2026 16:00:50 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAKIbGGsC/x3MPQqAMAxA4atIZgP2RwevIg61STWLSitSlN7d4
 vgN772QOAonGJsXIt+S5NgrVNuA39y+MgpVg+70oHRnkfwjhEtCzs5fyL01TGSsCg5qdEYOkv/ hNJfyAR/rU1tgAAAA
X-Change-Id: 20261204-dczid-bs-exact-e543edd341fa
X-Mailer: b4 0.14.3
Message-ID: <20261208-dczid-bs-exact-v1-1-3bca846f12e2@google.com>
Subject: [PATCH] arm64: cpufeature: Mark DCZID_EL0.BS as FTR_EXACT
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_070121_798484_4F9F26F1 
X-CRM114-Status: GOOD (  12.32  )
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
X-Spam-Status: No, score=-27.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As DC ZVA/G(Z)VA and STZGM write to naturally aligned (4 << BS)-byte
blocks, if software running on heterogeneous systems were to use the
sanitized value of this field on the CPUs with larger BS, it would
inadvertently write outside of its intended region, potentially causing
corruption or unexpected faults.

Similarly, FTR_HIGHER_SAFE would cause software to skip over blocks on
cores with smaller BS, an equally incorrect behavior.

Therefore, mark the field FTR_EXACT. Note that nothing uses the
sanitized version yet so this is neither a behavior change nor a fix.

Since the value DCZID_EL0.BS=3D0 is valid, use an architecturally reserved
value (0xf) as 'safe_val', for callers to check against.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/kernel/cpufeature.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.=
c
index 866385b490eb..240d4b595fc6 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -612,7 +612,7 @@ static const struct arm64_ftr_bits ftr_mvfr2[] =3D {
=20
 static const struct arm64_ftr_bits ftr_dczid[] =3D {
 	ARM64_FTR_BITS(FTR_VISIBLE, FTR_STRICT, FTR_EXACT, DCZID_EL0_DZP_SHIFT, 1=
, 1),
-	ARM64_FTR_BITS(FTR_VISIBLE, FTR_STRICT, FTR_LOWER_SAFE, DCZID_EL0_BS_SHIF=
T, 4, 0),
+	ARM64_FTR_BITS(FTR_VISIBLE, FTR_STRICT, FTR_EXACT, DCZID_EL0_BS_SHIFT, 4,=
 DCZID_EL0_BS_MASK),
 	ARM64_FTR_END,
 };
=20

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261204-dczid-bs-exact-e543edd341fa

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


