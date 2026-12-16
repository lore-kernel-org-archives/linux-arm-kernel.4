Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48625606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 07:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0J6rs3Eq;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=DcEhr7DS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=; b=0J6rs3Eq7+WyJwwItGYmuC96Uv
	BP3NP4c9Zmiz7TirYpjF0HWHbR/3rpp5rTTDo+owIVBF01CEy9w88I8oN4RB+cgTKYbjWDtmPp1Zr
	AqOt6L8Vm7JCFiY2GPkorPJRDMtCSOOKG/ReOVVKqvCRzEyQbG3NNPhnE72GoRM6QEHjp+V6v5gxp
	xDbmyobcFm1iV4GmyROabyWtU9ho6Sn7jWyfeRWPh5OUUMn4PGScym3EMt8I6Ny48ikv39CUuKZHg
	W/67ukOSLnAgAgj9FjEMo8wiJoUOmWoNW0AmufLq5lKiX1zF7z7+t0oDnd4uJZyGMahPjd4TU+zeF
	yZe5QCpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjCT-0000000CnJU-0xpf;
	Wed, 16 Dec 2026 07:13:21 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjCQ-0000000CnIW-17eb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 07:13:19 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso13898095e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 23:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797405196; x=1798009996; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
        b=DcEhr7DS4Q1N7Jld5tudjTEVDy6xVGhT+TfjGnHstf9mCbJIvOMzeEUmySmPtx2obY
         LfYVGcws8d8/jElmvxoiWo6hCaUXPilNhkkVpF1w9BMycHwNidHDIF4hiHz7QCGsQQ7B
         k/jBPQ0AUCrDVjvRZoo4D6OzTHN/YfbmfRo7gtLrxn0r4i5UW/yU0VbSLutm+mR91J22
         HK/GsoxHD8MIMLmDHlHOJwZHRMiNs1Lx8e9ecgcGo4An0JlaZBQMIdvvXIhRBdQeNio5
         STbIb2xqvbYXuOdkhSJo7HScpQCX1pm/F5K5U2xrpwzIn8liscZl/aVQy0M6i/oR2HrT
         ZFdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405196; x=1798009996;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
        b=LX9xsV/tat0zrdh9PGclfTZgz57VAkEGkbR59g2x6k5sSl51M+GK+MWDw3SZOivnc5
         A3viBYFP9gW6yobrVSpvC2qpMG8y4fiZ8CwFI/IDPcZC5Zkni+Xm19PUdphID0U5ro7J
         Aaa2dU3aie7PZqco4ULD+y/3/Z3cmrqmSevQ+riHbpvzTQS2Dl9yisXJyGZSJzGLux3R
         C+wJoTAzT2skP+0+PXhtI7xGy0GXTk3ZieM3kKC5Xd4KY1NGy0rlUIlIPFxSgFvUkP7y
         rry3M96MaOBx3d7YCwKVI7AVwuocZ85JSlwbqld31cGfhBnO+Aqisu93vKn7J6AfzIRV
         1tJA==
X-Forwarded-Encrypted: i=1; AL+hErE8ZaE9juCC0oKpTZObHIq0BYpS1JWqyyWMePd2QRlLZeCNSbALxx/w1uXYCvQWXO8/Lb/sAP+f6z1Recxsta2I@lists.infradead.org
X-Gm-Message-State: AB4q+uGuFr1BvMxrpffhQ9kfHjPuCdfJrQVcsbWu1PfMs0HJy6n/y/5J
	Qpp52ON/74Dcl2GjSlEe8e8mWKed5oNHADuWwhnN0mLbYOGlbd4NFzTj93M5EEqRq7o=
X-Gm-Gg: AZFdTZf2mtPHznKA81+nva+yoWDf1dtu1kfF2u9txdpyxBQwm1A5PLDa18eINPcI4yg
	keLwwvXAY3+mR2xCjnRacgWowvRFgtFGrEcxevr22HOzZWzQPz5vELOFvtFJ+FH/bMXjGHNCQRc
	viCAIijfAoEMNDrLfWM1mdtu7aEfOduSEzGEo9CLx5dg0DkXF6UlNO6LJ7vVxnDZ+COjdboasqW
	KdX75/mnlvfUl6qjjszGUF6iojPydRKexzzfVXLQakzqhvxKV2KD23AaRYGlo7UKvAOHzBusotH
	Rrqmb7izkOe+6AsvJfM4EfS76W5fvyzL+YnOlSiMQsmIXhdmfNJOAVlss7tDBIGZM1rgJ4WKW6+
	6hr445sU0SGhlRG8ZvjT8S5PMG+7jCqkgCyWa1slxGp3Xcvndfc6RLnAosyMuMoUGZ4AhQNnO5e
	n3f/Pb3GQ9x2gRu8U+hBa7lVOl4ts4fu0jgXpYWF1372tjLEYm0n1KcvnZ/ZxBQwutqe1q0/mBV
	DkITCLeh3VUtOfaPlPtWPpB/0Z2YWIVK7wJakQuTRKyEtLe28wYiozrxIcXUHnHX6KSPzwAT2s1
	kQZeaQD9PqTh1+PkmOAT0RwnmAwhq/lKCeYovKyrOQ==
X-Received: by 2002:a05:600c:a10f:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd938cbd8amr19547705e9.1.1797405195892;
        Tue, 15 Dec 2026 23:13:15 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm3663385f8f.49.2026.12.15.23.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:13:15 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/3] KVM: arm64: selftests: Add a couple selftests
Date: Wed, 16 Dec 2026 10:13:09 +0300
Message-Id: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WMywrCMBBFf6XM2gETSAj+irhI0ts2RaJkYhFK/
 91EVy7PfZydBCVB6DLsVLAlSY/cQJ0GiovPMziNjUmftVVaGc4bC+5ThVRhZ020ZnQOBtQuz4I
 pvb+66+3H8gorYu2OvghewKH4HJce/dl6R8fxASddzgCUAAAA
X-Change-ID: 20261215-nv-selftests-865c65d88e5e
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
X-CRM114-CacheID: sfid-20261215_231318_340769_E239DA71 
X-CRM114-Status: GOOD (  10.66  )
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

These are a couple selftests that I had promised earlier.  The
first patch is necessary to make the first selftest pass. Together
both tests take about 6 minutes to run on QEMU but they would
probably be faster on real ARM hardware.

Checkpatch really doesn't like these selftests but I'm willing to
live with that.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (3):
      KVM: arm64: nv: Make non-shareable range TLBIs UNDEF if not advertised
      KVM: arm64: selftests: Test the stage-2 TLBIs by IPA of a guest hypervisor
      KVM: arm64: selftests: Test exceptions injected with KVM_SET_VCPU_EVENTS

 arch/arm64/kvm/sys_regs.c                          |   2 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   2 +
 .../testing/selftests/kvm/arm64/nv_s2_tlbi_test.c  | 881 +++++++++++++++++++++
 .../selftests/kvm/arm64/pending_exceptions.c       | 562 +++++++++++++
 4 files changed, 1446 insertions(+), 1 deletion(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-nv-selftests-865c65d88e5e

Best regards,
--  
Dan Carpenter <dan@pereq.eu>


