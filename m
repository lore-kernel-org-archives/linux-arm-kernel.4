Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8AC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 07:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N+/CshhS;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=bDEPGpTK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=; b=N+/CshhS6Wqoif
	mBrEzpsluDh7+oqISZJ+f6FZG/HrlZzyIgZzDlanpddHEc97Icr1vDohyKE3rN8/aSYoVR48isJ5g
	arR1l5/zFyTk3H0j8JqYueEJASLGaBVYbxzfKj31zGzD9fAQ8QUVb4H9DHkMiX4iaMRBme2IAFwAN
	VRUmQEywzfdTtxz8ZAXytuYVUI0Tt2pEHqTsazp6SYe02BW0FJP5AfcKV7o7C3FdT4D2G/S/F3CD1
	dI1YkG2YZLbjltm25aaVKDT5x7qtLFfiuQgOxelO9nPBy1ZxcoUIaLzbnDpTxVM5zDW//araQ6I2+
	+FMSRMJwjEga8RZ2TeeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjCY-0000000CnLl-1MHr;
	Wed, 16 Dec 2026 07:13:26 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjCS-0000000CnJ3-3hAO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 07:13:22 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so11275955e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 23:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797405199; x=1798009999; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
        b=bDEPGpTKWw7PAdeu4WxAYKvgrUmSPwHz1jIeXc2PRKucTfXDk0DB8R2Lxh4Yw+i3iD
         PIyTNk8dq3Q09gasFlqj68ZI6a18v0d0YSBSFTstTakL+2Mm0PpLH/YEUGGWkteL11iq
         roKiSqMfKz+mYVb5B2WJOExD2iG++lkAFYVVq+DCGq9A8ko6Ycfmt6EnNoiUa0+31dEX
         KY0zuoBo8btcCdIduEMAaKWknvZbDK2/59u+6d9eRpV1md8jg0qSnFSKRraRGcbCFqZp
         1DYb/V1C3hMDeuevaXRypYPRcHbl0pwqbJg9fKlssFQUvG54Rbk5XkzOb+Bh71YgDqy8
         9YXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405199; x=1798009999;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
        b=xv4PDItYe6hVfT7WsH097LeXtsEn4Spo1j1uKQTVfoV8fs+mK57FozrSPdsB86DwYH
         rog8yLxxGj84mWPkWBg1T99WNR0jTKoQoihoZsTnWyExCVOLXS5koQyUHqYnAqzWGuux
         sBsH8J95OZjSe9AP5l+C+7pGmbvK5kHQFkuGamucHnrXWiyynnBOxKm1Pzs+9IJFSlsW
         eB3Jj4hgYM5UvhyFK86F3YsjoIGrqNwGHNUgVSnVcYVyCGSRcvtRnn3OOzs/K8zerOwo
         NdtpCCEMsJPZpHUwMVpSJPIzeQX4TJ8FZnyLxvUcNUzcB347bmUIWa+npTrr0cQQtOg9
         IuKw==
X-Forwarded-Encrypted: i=1; AL+hErHhNXHJ1ziHa9jtlma/tNqscQDmBQH0VEORieaWqvnVyDIQyjAC52H0r7yPYp6BiYJs0l2QLTx7cPyGIt9YalUg@lists.infradead.org
X-Gm-Message-State: AB4q+uETV73MrW3d4erkpA9Rl9dg/AM728Ur0fHZZrOuQJot0hcZ60pe
	T6V7XmBu0/z96zHNWKDLTeHiFAYtUMfYSNV5RyYvGeMRqByvaFa/XS601kR5aScijpk=
X-Gm-Gg: AZFdTZeGXq+SzFFHZoxm22JXaDCs/W3mLJARZajuJNe5lZ0OfQGt6vUGkSAtvhwf1S8
	8rzxa+d6H3jgK23Rh7eUw6y8UDACBUp7nU4rz4utKhzMV2fJUE0jtnGfSuTLFkZbs8HHyLxZ4cX
	tx61x3nYi0NAc1S+PTT+ARoDFEvNXeiUi3Ps2qdTKS4aX4VHz4fPvlFS2bIa2zrSzpJing5TYp3
	4WRSWJOPElIp+/VD6A7xlKzQ7QuY9h6IQMZ40xE1kWGTLAiU55KphkFAHj4WCLK3Mmph7Yu+O8q
	m7mih9WNOARvAYcvTatOcKWP4HFGkfXzGmm+oKicHFiA6R6ucIH9+r+Rr6rOV5v2ywQpCekOxqS
	+OOLjCfuEBWFjFX9AqrkajALyA4Dlc3U7puH8wtt9wPMK3rggxBupqXdFH52vqTNhcCJEoJSzWq
	qyLz/2zBGHgAbjjvQgM0UBVBUHGqeW6Ofy81I43h2EXd8zSiQNul5NtQLBXS5p/NSd7C6basRbk
	WROLIyVtMuuSQJhAY3II1mHULSYyvxFeWWJ+/KSCT0wCwdwUL0xcZ0qvBkCMq0FyI5U38aJS45g
	d2ovUhJO4CTy9bk5loOcsucj0m0suQ+MXB7mQ2qVjA==
X-Received: by 2002:a05:600c:350e:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bd92e614eemr28872705e9.26.1797405199013;
        Tue, 15 Dec 2026 23:13:19 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5ce08sm3597529f8f.21.2026.12.15.23.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:13:18 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 10:13:10 +0300
Subject: [PATCH 1/3] KVM: arm64: nv: Make non-shareable range TLBIs UNDEF
 if not advertised
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-nv-selftests-v1-1-edf9df930080@pereq.eu>
References: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
In-Reply-To: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_231320_941760_4FFAAD15 
X-CRM114-Status: GOOD (  12.84  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CPUs which support nested virtualization also support range TLBIs.
However, a VMM can turn this feature off by clearing ID_AA64ISAR0_EL1.TLB,
so we test for that in kvm_supported_tlbi_ipas2_op().  The problem is that
non-shareable range TLBIs weren't checked.

	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7)

The "ONS" in "TLBI_CRm_IPAONS" stands for "Outer and Non-Shareable".  The
Op2 values are RIPAS2E1OS (3) and RIPAS2LE1OS (7) which end in "OS" and
are outer-shareable.  Add RIPAS2E1 (2) and RIPAS2LE1 (6), which are
non-shareable, as well.  (The inner-shareable Op2 values were tested
earlier in the function).

This probably does not have a large impact in the real world.  However,
I need it to make my new selftest pass.

Fixes: 5d476ca57d7d ("KVM: arm64: nv: Add handling of range-based TLBI operations")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/sys_regs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index c84182e2d569..ba0a56f6550d 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -4110,7 +4110,7 @@ static bool kvm_supported_tlbi_ipas2_op(struct kvm_vcpu *vpcu, u32 instr)
 	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, OS))
 		return false;
 
-	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7) &&
+	if (CRm == TLBI_CRm_IPAONS && (Op2 == 2 || Op2 == 3 || Op2 == 6 || Op2 == 7) &&
 	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, RANGE))
 		return false;
 

-- 
2.53.0


