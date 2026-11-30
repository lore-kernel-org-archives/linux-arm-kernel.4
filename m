Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC0D606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DSi/MTHY;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=cPk4mbcA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=; b=DSi/MTHYCNu9bz
	mSRIuJbnb54KnFALQpJ67fWxh0C95249ryNy0brdK82XeKzA5D0PVJ9bBF8FBxGX/C2Z/BW/bM4Xg
	0Uo/saBw+MrQpE9j/weyDYgxlqNbV8gNX/Da3d3gHYXLlTdvio4WpkgNeQwJsqdnZY7r+uamCDaVR
	T/xNtEetc118dqTfbZbGbGr8QDa/8OCM8iBRDGGrgzohSvP3tmzVvvbIcpLLSbkC11RipnEMmpUnj
	A9ypv3QRQhXgvRri63lds1qTuVE9nQD7DhPGwqHhaoLMlEZU76X4Ip8ymsUfzOVNSj5vJbO6zCngO
	RfmBLRTfz9KZDCDFSbJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx4Y-00000003pFz-3NH3;
	Mon, 30 Nov 2026 08:49:18 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx3w-00000003oqx-0FGU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:48:41 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so7143161f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028518; x=1796633318; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
        b=cPk4mbcAn0z+2WZjUSLfstjF/AaAISh0nYL/BUAiIFCHMR0LPQArL7cHvEiMqsGDY4
         mVGjz2E5xZ3YoMKhslJVHKUQwcVAQb2y367H6cqZroJQl1KlrYZpx+CD7DNIIaCoxh3A
         x0LvUeJwllsT/OQU/z4QQjMbxC3a1iBi8e2jIp75t5dTiekfzPEwu7A+Ugsxt09J00h/
         cHssUNHXDlcitHRjs+yCbTWLoRSzZDBzJA+XBJfFlgDIOE0VgghuRKEFyb/CO6DlRP4L
         a3I62JaerewZJcn5+8LPlo02DjSR4dHVpQg3JrqLt3kPO8dP/XL29j471yvTiZZCfZDk
         3Zlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028518; x=1796633318;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
        b=LwSoNMnVN/a48FT1PR5g5t+RJUlBMtvZ0Jj3Li4Y8TM29G4CRgjY0vfyqqhml6545V
         zb8j04/JZYDDFc2tI9PBczo+1ctgczbN3AsUxLv03ar7BJPB6/eyEGA5GOXGR30+z+pL
         TDI8OgQR8XePEdSrNxQCzsYzjTD+emv9cIhri81Abv4GYnIs2o0AsoYW39pB/WLoA/XU
         zkUjyqqYa9PguIkJTrL4QYxEjuGfr5gk2pj/RTvQec5d1Nny/NujNMBq30/fgtDtX3Gu
         fHyo7e7q1kboO8yIeBcHwaXmFrmpiofWefTTnHfuPDox6z6pO1O+U412sqPxNppAgarM
         tXuQ==
X-Forwarded-Encrypted: i=1; AL+hErFtC8FxW1iXrzCwgKS2M6VbdOUemfR2sCpJslgBFoK6ubvIPA4gf3gXQAs9+e6PW0Ap0a0D13p0kvgSAdhdZo5N@lists.infradead.org
X-Gm-Message-State: APuU4Z/VYePw5/ygFO6t2XsQi4GKb2iaqKmtBwawHHajv/HTxyeiBDf5
	aYpL12ivUJ5e5ddejb9LW6lqVKIsnfOyKDFQezLBPQ+lJ9ffqtdk0X+S3RtC+8kkTtM=
X-Gm-Gg: AZFdTZe7bt+OEedLN4f5ZEgkRw8pgFA8Uj2VxzLhkMBLo3YXj1QEPd4Ub10HG540stT
	aCNr0r7u7tAYBG3B/QwD4wudcwfEr6j8lqxFVwFAUuhgeHLVCWxGjwvEokz62ZipCW9QF+6lJpT
	d5g6QrElPGduPdsD+RnmSaxaNiU1fUuPgX5aDxl/tjSnJ2s6x3TJst24BBvMe7B1ZkWHnhP3At9
	VDPsNXOPSdSRv+GQZr+ELOYFJXKV/RB4mpev4APAvnDpMkopk2/HzRNj0gfhEtDl+Tc3xOBkr04
	W1qTXpYO0XFkN0O9j2KWzpANabFBw+g02bWbRUjg6Ws76jiwCtfAL5XFBL8X1l7w+eN6yCXi/jn
	g4pW1D7mRs49Elf0ux3g9CyWF8vgHrBUoSQlgNromgJdNIHV/RHmprU3VunInqmI1LV2slGQJ3M
	YPsZwP0J1VIq+ZFhOAUUDySId2JKSB5VCTUNTvFO4azHQj31mH5C/FwDz1HAczNUvREEWCIpEfC
	Fy/8v3Zx8Cc3EVdIsVSbOplOptfzo91FobrR/hvaKHOGKvqAedBObxeIYJfVahaKluOhjPmeIqg
	JfCYbSHDVoXLKDioRqs1
X-Received: by 2002:a05:6000:2881:b0:491:ef0a:1f5d with SMTP id ffacd0b85a97d-4be2d386aefmr20426362f8f.39.1796028518034;
        Mon, 30 Nov 2026 00:48:38 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm57666215f8f.23.2026.11.30.00.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:37 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:17 +0300
Subject: [PATCH v3 5/9] KVM: arm64: nv: Discard nested SError in
 kvm_reset_vcpu()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-double_exception_v3-v3-5-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_004840_114106_2B16DEF8 
X-CRM114-Status: GOOD (  11.27  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Vanilla KVM stores a pending SError in ->hcr_el2 but nested KVM stores
it in the NESTED_SERROR_PENDING flag.  Clear the flag for nested
SErrors when we reset the vcpu.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: no change
v2: New patch.  I split it up like this to make backporting easier.
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 4b1917b48edc..1899d927164c 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -206,6 +206,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Discard a pending SError */
 	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
 
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.

-- 
2.53.0


