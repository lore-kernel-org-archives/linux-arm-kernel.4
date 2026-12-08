Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6B9606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tt2p1+hO;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hZeB+kbw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mSK7fYVsSfK5IFjopV/aVu9nfwJYIZEET7M6k4/JPcQ=; b=tt2p1+hOXUx54Yfapmr22YfaLO
	WZCSTjHoI8D1f9MUYIQ1iz4fFI7hFTEPuWktG791fmMr9uj1qwADQ5H6XA8/gob5h/6apYPzfMYjP
	rPnQY0qzX88pFHZmHb1gf7LQx0ttsvmJ6PPoxFGZ6zETHp4N7203sH1Z2lFA4Nm2qcAFaGyDD1lA2
	gFzaCBe/+N9BsB5J4RGIGZixi1766JMcLUh+RczZu/PMKBAyARlkTLxqWGFlhbhGPDjf9GXk/7UOQ
	eA3Va8D4lFf/MK8qLfXqTe+3yx84GLM/r1EKfwcUaejXlblbnsogXNXUjCA8n0JGcLEJxMO75Nguk
	i9Pxywkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawhy-00000009KiD-3xUy;
	Tue, 08 Dec 2026 15:02:22 +0000
Received: from mail-ej1-x646.google.com ([2a00:1450:4864:20::646])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawhq-00000009KcC-0rBO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:02:21 +0000
Received: by mail-ej1-x646.google.com with SMTP id a640c23a62f3a-c542cf1dd12so315857066b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796742083; x=1797346883; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mSK7fYVsSfK5IFjopV/aVu9nfwJYIZEET7M6k4/JPcQ=;
        b=hZeB+kbwx5pjz/gWInLy+E9ueB2JrNSGXYTeRpZWo/CTOD/6bzJJrLyMZ/1lci3q1L
         VYEJkBkuj6Tmn9LkHsIFk88y2cCL8Ya3+1rNhngKlBaspMt9uDPzycnwu7MTopuy5RWq
         CzWQJRoVYfRgBLUX/jWYyDGNy1cUXfIrJeF65kVBA+tGE0tV116V6t5h2GhwLB07V4cX
         WiWdeDlh8DrB4lm/b2IxXuuyiyvDx5GK3X03fb0s/ewyU4yrmvsS+E75UZWLQ9I/XiPj
         AvUjkDTt7l3vuPKjPZY7SkSHIn5V09Jkct5PX1/HUt7AtWjsjdo5jCxOaxbaVc3I3+Wj
         0HZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742083; x=1797346883;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mSK7fYVsSfK5IFjopV/aVu9nfwJYIZEET7M6k4/JPcQ=;
        b=UUZbcUB/tpoAe0pci81g3sz4+nQYLtaRC1BSc3WSiqXkt0H6aIQ1tKbvdasMm/K8Ej
         G5tJZkW1Szvh3I8wxpgwAThXffaMgfEx+fSpw5FgfVkO5AAJPUr8kZLNotN67VaZwEZy
         TWZl84E6yhvtWopmdmmUtiP1Y2NG9N7JcwKwFEgKBBbr+QhSOOnZii7itaZqV7R1SGm8
         PS7hH5+qCgkaADzyRJ7hBNa+AJ2Q1OYCTphQlQpmhhEFODRH7mM5/5e8lmK+phcaHnPM
         OAJC8kqGglDHKCTjIkdyo69NAPSi5zbtbgQ5z76SHNlycsyqE0GtfyEVsWqo0qYl+k0y
         wLBw==
X-Gm-Message-State: AB4q+uEqEeShJ4j8OGVNkFJxk5dP+JP2bs0u6LFE00FiIpFIBvc0dUbO
	fSFS4oE0FHax1OVqcixLzKfnfyQ8iorlut6y5sLeWDdZ0FZZgN9uBeVvhOo8pFOiT40o2sGzNfy
	iNQ==
X-Received: from edcnu33-n1.prod.google.com ([2002:a05:6402:c521:10b0:6b8:a205:deab])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:1f02:b0:6ba:9025:53c2
 with SMTP id 4fb4d7f45d1cf-6bcc192e4admr8453685a12.20.1796742083355; Tue, 08
 Dec 2026 07:01:23 -0800 (PST)
Date: Tue, 08 Dec 2026 16:01:17 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAL0bGGsC/x3MQQqAIBBA0avIrBtwJAy6SrQwnWoWWWiEEN49a
 fkW/7+QOQlnGNULiR/JcsYG6hT43cWNUUIzGG0sGd3jdkjAJSMX52+0mt2wht4SEbTmSrxK+X/ TXOsHaQxIeF8AAAA=
X-Change-Id: 20261204-gmid-bs-exact-60ea7fd46111
X-Mailer: b4 0.14.3
Message-ID: <20261208-gmid-bs-exact-v1-1-a3aef6ff4131@google.com>
Subject: [PATCH] arm64: cpufeature: Mark GMID_EL1.BS as FTR_EXACT
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_070215_177992_B5CB00E7 
X-CRM114-Status: GOOD (  12.36  )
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

As STGM writes to naturally aligned (4 << BS)-byte blocks, if software
running on heterogeneous systems were to use the sanitized value of this
field on the CPUs with larger BS, it would inadvertently write outside
of its intended region, potentially causing corruption or unexpected
faults.

Similarly, FTR_HIGHER_SAFE would cause software to skip over blocks on
cores with smaller BS, an equally incorrect behavior.

Therefore, mark the field FTR_EXACT. Note that nothing uses the
sanitized version yet so this is neither a behavior change nor a fix.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/kernel/cpufeature.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.=
c
index 866385b490eb..6d86eb90833a 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -617,7 +617,7 @@ static const struct arm64_ftr_bits ftr_dczid[] =3D {
 };
=20
 static const struct arm64_ftr_bits ftr_gmid[] =3D {
-	ARM64_FTR_BITS(FTR_HIDDEN, FTR_STRICT, FTR_LOWER_SAFE, GMID_EL1_BS_SHIFT,=
 4, 0),
+	ARM64_FTR_BITS(FTR_HIDDEN, FTR_STRICT, FTR_EXACT, GMID_EL1_BS_SHIFT, 4, 0=
),
 	ARM64_FTR_END,
 };
=20

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261204-gmid-bs-exact-60ea7fd46111

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


