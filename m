Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4379606A6B6
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BuNaMpET;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=AoVMP/Ri
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xGvNCs5GGdmCBJRQubBErC9fmGyWu98RqOXH7MRcR/E=; b=BuNaMpETkC8n5yaYZyBqrF6Y0d
	nebYEED4pS+JAQ5Gox7mOOFKoYFh519a/vsBPj3qOGZ8JPVRLUEx3G2xZ0zDbdXCkE1j2oIlahbWU
	BF+ceauF4ZymBor59kNNRpQ08N8ZbShu1r6K7dtTNCpB9Omfdz5badnqo96h64Inov38/pcq+B9y7
	EaEFDdptTfd0A4XFLL0xlorSKpko5Stuea1E59foEIZsGpRXT1Iz7ELJ7JH2THUBUFMvLY6zUtT/B
	FKyZIFzivFCJs4YI2ynZjMvgeuCxo9FbjjXl9VnqKW6zmw6ccoy2n/TlSFnSzTAsImqzT69RunHX1
	5P0nheag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhGy-0000000B36L-17cW;
	Wed, 02 Dec 2026 10:09:12 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhGt-0000000B324-0FdC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:09:10 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-48dee593f18so12247748f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796206145; x=1796810945; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xGvNCs5GGdmCBJRQubBErC9fmGyWu98RqOXH7MRcR/E=;
        b=AoVMP/RiCXRG2xXYAHz3Gn+6/6+VhPcOzd2ahkg3SvHz4L9dpftUUaPKWi+u6TrIC4
         pO7ylX/3jbE+xeMrt8jz4WZrI10epJPiS3l6oAOhpbAFrml466vkYKzACIShBjHL0Sxm
         GfxAf63xR8UKu8HSxefuH9j1Zqff+TMlAoERuMyPrp2l+8eN9iVvoIx4ltY5PJacafvT
         +1QRTr2RaDFh8MEikspJvVBE3+cdzthJtbkIcJaJ4p3y2SGbaajJKJVWPyJNDxRVhYND
         UAZYuj3yUDfmTsX4kl1rGe3nfceo+HKKjLTeghrWmhGFFm0/R0mNQ1K44+Ab0zMou0jg
         GE/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206145; x=1796810945;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xGvNCs5GGdmCBJRQubBErC9fmGyWu98RqOXH7MRcR/E=;
        b=tGV1izf8eunycl85DluHrjGGnRprfpBrzNp36bSlzlXl+a8Xans6+Q08++SV0T5xy7
         Hx3n9z38PrJE4YwTh8SxrO0Wo1BjWWS/qaAuHI8goUkfnyvCRhlm8WJBBfwqt0AxCZnc
         fsUL+/KWVnSRxK+UlfRnI6yUOfHzHOoM14hpBbxdABP4OnQJ0a1m4q1DjDKluEEpktOh
         23D9BFG60n2kZzxU+itsFPN6NXyfh/t/9cj45FnSFSRdz+/Xueg6dcdkjW/ngIIhIfy2
         rI+Tqszk9Q9uPscR5dpFuz56pmhCsQI5i9O9QuN+36XLogs/BvA9AeNntOAhQavJpF+8
         voiw==
X-Forwarded-Encrypted: i=1; AL+hErGym9uObcs4Zr8GUi1YoRWrKOcjyeZElgYPialqs4i+/xXySfqkBQzi8VmtSRX1ZlagbR+d/b87/5hxRsht12oJ@lists.infradead.org
X-Gm-Message-State: APuU4Z8hvhyLmWDNMAChrUU4o7F2K4hvsavmb84WrP+1Wxzc8LNoLoW8
	R4CNL6KQPoFFAUcrTnHyIL8YIbcq14IIbaf8D85fpXg6hbrD5Y8F2Dls0fsOW/lb3qs=
X-Gm-Gg: AZFdTZfktGmmzul/Yhw0GTAmz1kYC2mbwAULZV0Ox48C+XvC00G9ZD+b4U1Ho6WoS8N
	0F5vTMLppphnWQc2Cvh1mBztyST5QluL9+uegPMUJOAHBm6ARrTtVgx6g2Hh+4Dfuy/xo2d8+XO
	dXLe6TGytb0PWZzfZXHQQBVCcneXtmmNhKK0FlmQ7nZIzvh3xMC6bRi4mqQZ/aO80qesxwISUCC
	guBCzpOliOJCY0WvOH3Ror809csjYC5MiS1VdjdlebKQhDXT6C62/AmLy50djVuClr0bumNJpXz
	APiDP0z1ZCLXCM6qNPCxqp3lESRtsYvWusm6ZNyrKv71Fs3lM1NjIKyM0i5GdIEsHrJz1yua7L8
	5Cob4lvgnyl2zDecPfrYZNTLo3RqT913raL6R7B793ODsEnApjQq0t/InETnceHJCNyzXpBdwOg
	ATwgzrz6ujxjWcPRlwLaN9Ea/ZYhzXfbHuYhqiEKYCWWd+LYragraimiETN03ecVkbzq+W/SXw7
	8LnBLe1YbztmDAjNgP4D0Gm9PJnFni0R/A26OFv/ASAxPDPltuR5ReBeywH3tVv7bEXOWy+6h6p
	CXL5vkUHSYsZUS0AsQI=
X-Received: by 2002:a05:6000:4a15:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4abb2168f46mr77786177f8f.9.1796206144904;
        Wed, 02 Dec 2026 02:09:04 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm64336435f8f.46.2026.12.02.02.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:09:04 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v4 0/5] KVM: arm64: nv: Fix AT emulation for nested
 virtualization
Date: Wed, 02 Dec 2026 13:08:55 +0300
Message-Id: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWM3QrCMAyFX2Xk2sgsqwVfRUTaNHP1IkqzFWHs3
 W39uQl8Oed8KyjnxAqnboXMJWl6SIVh1wFNXm6MKVYG05vjoR6UgjNlg2W4KktEGp1lY53rbYS
 6emYe0+tjPF++rEu4M81N0xrBK2PIXmhqr59w/xe2GLbtDd37CVyaAAAA
X-Change-ID: 20261202-nv-tcr2-v4_send-cf75e257705d
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020907_144138_BF68504C 
X-CRM114-Status: GOOD (  18.31  )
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

This series fixes 3 issues found by our formal analysis at Pereq and
two extra bugs that were found during the review process.

* VMs were potentially using the TCR2 bits which weren't intended for
  them.
* It turns out that guests could write to the TCR2 bits even when those
  bits are "hidden".
* The VMID wasn't handled correctly.  Roll over could happen before or
  during the AT execution leading to invalid results.
* Sashiko pointed out that we need to test ->last_vcpu_ran
* Also ensure that ->pending_unmap isn't set

I'm not totally sure the rules of when to CC stable.  I included it on
the first three but I didn't include it on the last two.  Commit
94d0e5980d67 ("arm/arm64: KVM: Perform local TLB invalidation when
multiplexing vcpus on a single CPU") is basically the same as patch 4
and didn't Cc stable.

NOTE: My AI review process says that AT is still not safe under
PREEMPT_RT but I'm really trying to focus on Pereq bugs and I'm spending
a lot of time fixing other bugs.  So I'm going to leave that for later.

Changes in v4:
Version 4 adds two new patches at the end.  The rest are unchanged.

Changes in v3:
In v2 patches 2 and 3 added traps to prevent writes to hidden TCR2
bits.  Marc didn't like this approach and to be honest, the patch
had other issues as well.  Marc suggested that we load load
PIR/PIRE0/POR unconditionally instead and that's the approach here
in patch 2.

The other thing is that I have been trying to improve my review
process so I ended up fixing a bug handling POR_EL0 in __kvm_at_s1e01_fast().
That fix is now merged into patch 1 since it feels very related and
it gets backported to the same kernel.

Changes in v2:
1) Sashiko pointed out that we need to restore the original TCR2
   bits at the end of the AT command.
2) Clean up based on Marc's feedback.
3) Trap the writes to the TCR2 registers (normal and nested)

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (5):
      KVM: arm64: nv: Fix AT emulation for TCR2_EL1
      KVM: arm64: Load no-access permissions when S1PIE or S1POE is hidden
      KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation
      KVM: arm64: nv: Check ->last_vcpu_ran in __kvm_at_s1e01_fast()
      KVM: arm64: nv: Check for pending unmaps in AT fast path

 arch/arm64/kvm/at.c                        | 66 +++++++++++++++++++++++++++---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 40 +++++++++++++-----
 arch/arm64/kvm/hyp/vhe/sysreg-sr.c         | 15 ++++---
 3 files changed, 101 insertions(+), 20 deletions(-)
---
base-commit: 5a7235e9adff42aa043ac9473dbeb0354dca0967
change-id: 20261202-nv-tcr2-v4_send-cf75e257705d

Best regards,
--  
Dan Carpenter <dan@pereq.eu>


