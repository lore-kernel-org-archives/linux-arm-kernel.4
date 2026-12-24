Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568E5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 03:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B5RHFp1D;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f61cWL46
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y9DtojXxSiGnELXKgSgiaCvbcZw9mV+NiCFdd2TMzEQ=; b=B5RHFp1D+DSsy0
	OCsgNaQ1QQ2k55zCw/Y/ty9rIbkrKK6yQdMKj51hzUuwgbyQlSuiShVmap6jZdrpaeUeIo22P7Cz5
	ARyJf7am70CnB9zWCi+MnR5KnYav91+9fRbx7KcdkTRsuCqBVwfOZYUjY0bJMBnVhKn40rq8c0ZXK
	GSPrt+b/H9Xx4ID13rYDyGxNhAUzF64wNgWFi1Gz+gDM1IGsgz7RTYv2+LDjD0NXOq9ImC8NUKIz6
	GM0iNcAKspVISVyMudD4cOEaEmOvqY9NfbwgKAhi6gAA1rSmszxKJWESZRJc+1SesMTG2gMns8YN/
	v1BJI4C1mDA9PPBrxyLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZ6U-0000000EM1A-2vX6;
	Thu, 24 Dec 2026 03:02:54 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZ6O-0000000EM0i-1iIB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 03:02:52 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f721f49a7eso14799905ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 19:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081367; x=1798686167; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y9DtojXxSiGnELXKgSgiaCvbcZw9mV+NiCFdd2TMzEQ=;
        b=f61cWL46ISNmDcouozdVVlNCDXLV/g0h/7JBUa/3/8rVadBNYs0BHxgk1NpqvEt8VG
         wL3oHJkhb5cc8SAzrKtx1/eUodSXu1I3aavJ0OuGY1BrOxe1LhQLIU/JI/6o9iY55SGz
         GCW1zB8Anzah0L5WdPQ5csuQH3EjivmQu3m5LIiZMGIpThIt4dg4YML/7q3go77/ikNX
         VoO1IZfviaDzrx+rGOzTOrz4IbfPbv2meFFNn8jhAuXBSr1KJKrJfBhiabedE0cayUPx
         CU+04ZpmwV7ZayV2kvXAJWo3pufX3MLvK95GH1xPIDzQy2Yo8sdpNngM8W2iAZd3JeNk
         FxUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081367; x=1798686167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y9DtojXxSiGnELXKgSgiaCvbcZw9mV+NiCFdd2TMzEQ=;
        b=phV4hv+CgICLo9iZ3sxDGWsfKgSmCkpW/LeH3eSysGD9mYoEwi8eEbw7z0u0B/EE9O
         6zfg/U+2wCffuR227h2rfxcDbLvXCJaWLkn7JKFVJvKNuIuML78EdZA0oko0s5QXAw7S
         nqm4zrfQXWqMUtqlIWX1FFiomY8NJV9TMjqlUsG5Ybqpm66ysqmBrJ4sikuZwWOqmvk1
         x2G9ncXSJ1chR18t9QxnSEvfLuXRhbKqTItBhTSfkctCF7+XcJPN1LEhNzj4b1xD2Ptl
         om+f6br7I6Z/CTMjA+p2Q11ZNyaU3MqK4tJk1r7DtlJayxoZHHb+gs6pt3Fy4cu+CK2S
         00aA==
X-Forwarded-Encrypted: i=1; AL+hErF5cWgPJC4hrq8ioMTF4rM//q0xNmLkKTwbBqSSYvx9I/ETVGV6AITf57A1nqeXh2gSptP1ZEY5P52MH5eqjNo4@lists.infradead.org
X-Gm-Message-State: AB4q+uGNZXU334srP+xEfDqWQTkKs9va1rJoOgpcdIQ9MntBY7mgsKZc
	CyjjmQYLTpEtVFNpODXB4QBX/PpFOq5gu8ch1CRBrJ5yfijRexa949Jj
X-Gm-Gg: AZFdTZdGTr8ejtWmQ4sZC8fhCDLQ/MAgLotXEQlL8UZNLIF4I8OjMDq8Q82VZJW0SL8
	Bhv0Ksj7A9fAEXx+pFAY5mEOVBjeXBRJJjAyYVSOnMTQU2TWW+V4wdD6Jt8FPUo7vJ9jZj6xeXP
	36RMwWELMp1w2RKWfWE0Tyjm/xk5a5O1Ee2MC7PUvzplF7bYWgzR2MOj4noty7uMfcsvAAIO7CD
	VAwg5cw0YYXUf1J8cr43+uSLnhz/Op8lTl0EGzrQ5tAiDa/asuOmJAgjUhRyS/qdq9NGAqSysl8
	1z+/5ENFgW7UFMSgGQdmDkjX7ged9NlLSh59ua7QZmu/CUGvJ2TBHv59H15bczjGagnhglb5Dce
	inwqbZ5szo6Yj++wbh3JbIHUH0KZJSyXhe96mLSV/bEosA4sSzK/BwvfVubXjNCitlFPMDkK0ij
	8yvfyRzaVTj+4L3O8HFzkQppqspe4PdAz+kE58u2hePnKC/E4l6H4I7cPiaLvFAQO7DrVUprK1i
	T8SbVaXn7cOExL3BJluV+EsWzVALWFzMMpAzb795LGOCKsT0nI4xu6vqYvDYb7btveSvd7/SOZG
	1sTXyLsmAWvpbOjAHQLD66htXPfZwFrnkOsTkCkVTl2bjvqHbhVTzsINBEY0v8UNpsiqN0FuZPF
	HFpGoJg3IT0ia5/F0FA==
X-Received: by 2002:a17:902:f687:b0:2f7:495d:e07d with SMTP id d9443c01a7336-2f77237ae3fmr57008155ad.16.1798081366914;
        Wed, 23 Dec 2026 19:02:46 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5963a6ff9sm101485945ad.23.2026.12.23.19.02.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 19:02:46 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	stable@vger.kernel.org,
	Zenghui Yu <zenghui.yu@linux.dev>
Subject: [PATCH v2] KVM: arm64: vgic-v3: Check VCBPR in VMCR, not in the guest's operand
Date: Thu, 24 Dec 2026 11:00:12 +0800
Message-ID: <20261224030239.65282-1-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <aywlEY8K6JjbMtHb@kernel.org>
References: <aywlEY8K6JjbMtHb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_190248_537710_D0157B18 
X-CRM114-Status: GOOD (  12.81  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use
generated ICH_VMCR_EL2") rewrote __vgic_v3_write_bpr1() and in the
process introduced a bug by extracting the CBPR bit from the wrong
variable. Just fix it.

Fixes: 4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use generated ICH_VMCR_EL2")
Cc: stable@vger.kernel.org
Reviewed-by: Marc Zyngier <maz@kernel.org>
Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
v2:
 - Trim the commit message (Marc)
 - Cc the author of the offending commit and the people from get_maintainer.pl
 - Add Reviewed-by

 arch/arm64/kvm/hyp/vgic-v3-sr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/vgic-v3-sr.c b/arch/arm64/kvm/hyp/vgic-v3-sr.c
index 2dfb5ff9db57..227c078c2e99 100644
--- a/arch/arm64/kvm/hyp/vgic-v3-sr.c
+++ b/arch/arm64/kvm/hyp/vgic-v3-sr.c
@@ -903,7 +903,7 @@ static void __vgic_v3_write_bpr1(struct kvm_vcpu *vcpu, u32 vmcr, int rt)
 	u64 val = vcpu_get_reg(vcpu, rt);
 	u8 bpr_min = __vgic_v3_bpr_min();
 
-	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, val))
+	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, vmcr))
 		return;
 
 	/* Enforce BPR limiting */
-- 
2.43.7


