Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54816606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YbwpvQU9;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Dpu/8909
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PCBmFKnZEWdPWbmA93hjcmTEDQFpdXV+O7QnAJtbpjI=; b=YbwpvQU9lUTdcp
	YiTeR/xDpxoa0kMZwYLReyt+aG+xbUDCYHb7iS24yQdrNURd8705v6sgctqYteSSwUZIeH5mZgljh
	YG/tq14pKnhz/FRnM4X6WrmJs3cosqEX899AtKVA55p+8rpUUgrOoUBFqTEgG+T7mmDo/N3AuG2VD
	JX6sgOQ/R/QxxLlGPL4TtfREB7+cijPvn+esvKVnHApN1ZrVZ49iXpFLjLEfAwlgpcXHQXNsIMmPY
	3sPcYAMa7JthQvyZrsuXzHdvSxPkILRCsHOX0LtOcKc6kQhmf4tzBjEHTmmSpRKn5E7wBj/BpBTmZ
	4sZZLOE2CYlSENDCDRtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW33-000000028uf-37IT;
	Fri, 18 Dec 2026 11:22:53 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW1j-000000028cQ-30Ji
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:21:47 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so15713005e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 03:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592890; x=1798197690; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCBmFKnZEWdPWbmA93hjcmTEDQFpdXV+O7QnAJtbpjI=;
        b=Dpu/8909y5mzoUDvL+PvokVMUvZfXQ4VRvrvCVttvDDFtHI1Fs72vjoAciPgM4BQj1
         0qIPQHvED2FolukO2/yc3OyJzMCNn5depGC0kEkEk+dZPCUTMN2iqKq9FCGRsinMRkfH
         Mthgiki65z4C0Zs9V8z8OebrwkfbMREaiah3P6hF8z8UglRh8dJGCC0Ycpf2C5UWRiYB
         vWB7R8Vfd0xAzmuaqWTzPHRCbihN0u6I7ZeH0GoSDdoYjtcyoD3nPm4KQTBDo4Mx/KHO
         CDlbHC7aGQZnX1WW91W7grig121M1JkisPBw/Zp9Z2H89viqxFZQXqXPIIBX5ACHI91V
         dcOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592890; x=1798197690;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PCBmFKnZEWdPWbmA93hjcmTEDQFpdXV+O7QnAJtbpjI=;
        b=ywviPnIUocY4634HKYE72JyCsPgxKPocooRwnE34Hbb4V6hhgAXm3ZvYPBmlq/mVzQ
         n6Sb2LRGsTch4HIFWcL8w0WM4R27aNoN6YQpWOBgwKmyi5o5S1Wp+CitULUAgGsA5dJR
         S081RX+Cchnoiw30+lnlgurHfWNwjjObtfGEm3UybGxugrX0qHh6hAFoPWRxv+/Qxkt9
         G//bN1z8quZZq5q0YoBu+Hw3P0vahcbXgTSMUof0L0Iu5c233wonPpe9rDq+yIzpi3Dt
         o1bhdXH019t5iYsrKHnzXgu4mC+TJ6fMcOntQOPfZM0P4aTC9N2q5QP7TX72ENUmyTlV
         qFsg==
X-Forwarded-Encrypted: i=1; AL+hErHdvGi09hnMbhmlHa3E69DDvQ6ChsZ6A31P2MltvjBBLQGmF+sQwtUKWUWOfAMC1C9dOtJZWUwkpXq88JHD/XHH@lists.infradead.org
X-Gm-Message-State: AB4q+uGQSdqROZowRx+d8KIqpkib7WbJcSJwVRUgm9PVxcay5dmaWDOl
	3EEMe+Stv3885dfWlqcR81H/sHpLJFgRcFSMp5c7TqM+35lqFxPx+0avT3g18NmdlWc=
X-Gm-Gg: AZFdTZeiyx26NDlHN1aCGcUAmzYJpk+zrg/duYLXUsPTRmHyJol6f2SIniTm3yfSBwL
	yy8KZgJPJT8ynAD7AwaEnhxxizTpgLE8uLwdaYSTA7FgN+gfHa+J3YDY5NNMwFhIlDWbA+OMujd
	YUTVJUIisnh1mu3eu+Mi8amGgEoJ38HrZYy99CKXxsJfW3fcIneIl2BmmdmmV1aRKWO6ov7ouLH
	QVWNsOY+wHWYG0roU8Pqu22lL+t0QFKCCp/N2OdY5BCCL1jo8IBQx1OblGwZrEXWl4M3+nR21cw
	IpMp/FmOZxgl91JWhZAP2JcynX/0ceIzH7h6/x5Xelv7/d+PZag5iTHXvireQAI67s9Y1BXwwef
	JSNQHCE+qkLK6FLKv4NTgMTlNiCiYj8uyfuFo9DMFoCV+itLLARTg9kfsIJDpY/GZYUXVClL+y/
	7BqwnerQ02vXU/B/1D+kxeJq2w59yzwD3/SRAFBNfZmsUSgq4t8lqtQK8xT2M90kIpC86O0aCqT
	3O1nYJvwHTinjm14wO5/FakpY0I+L5i3VeXV2rjKxALdJRmEFHOA4aZCQ+r8mLqWd7lPMm/Fjoa
	2e+OwV1yoFGQvF9lpZTfT3SfA6WvAQ+PqHYJ0XE4aw==
X-Received: by 2002:a05:600d:c:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bd9e0cea28mr72702445e9.19.1797592889718;
        Fri, 18 Dec 2026 03:21:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eba2ea9c6asm12307982f8f.18.2026.12.18.03.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:29 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:03 +0300
Subject: [PATCH 1/5] KVM: arm64: vgic-its: Reset ->vgic_its_base on error
 path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vgic-setup-v1-1-b4fac7ab895f@pereq.eu>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
In-Reply-To: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
 Sascha Bischoff <Sascha.Bischoff@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_032137_510009_0873C99A 
X-CRM114-Status: GOOD (  10.83  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ->vgic_its_base address is supposed to be VGIC_ADDR_UNDEF until
we have a usable ITS device.  Reset it back to VGIC_ADDR_UNDEF if there
was an error during setup.

Fixes: 30e1b684f0af ("KVM: arm/arm64: Register ITS iodev when setting base address")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-its.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index fb6be8d74f21..68727c091db5 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1905,6 +1905,8 @@ static int vgic_register_its_iodev(struct kvm *kvm, struct vgic_its *its,
 	iodev->its = its;
 	ret = kvm_io_bus_register_dev(kvm, KVM_MMIO_BUS, iodev->base_addr,
 				      KVM_VGIC_V3_ITS_SIZE, &iodev->dev);
+	if (ret)
+		its->vgic_its_base = VGIC_ADDR_UNDEF;
 out:
 	mutex_unlock(&kvm->slots_lock);
 

-- 
2.53.0


