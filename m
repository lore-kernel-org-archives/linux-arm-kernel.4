Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13D4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u+yfu4qO;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Vx9a+Qvx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=629TDcVckIeDDzZbSWnG190huwP/WfvnchOjgJRRLNk=; b=u+yfu4qOw5qoeyUEKO3SmXCNBA
	gD68YzDoSn+BZGH1iEevqnB2WQBMejJvcmz2TOPR9dz5eBCc5sDuyATE5tqp8yaWg4PkpjNkY3ZBM
	LqkXHkdM3QWDM3cep9LXOrnKHF9h/9kbiLr6sjcboZui2LeqLn6XwSDhOkFOWpG9hMz4Wey4JTN++
	TKHtYLnxj6PA+6ZhAAjbexFvb8aqew0N89/cg7kfY1gow0OzdPkAYjdkXgpDV2xthzhUu6blrSRpn
	ka6dJP3ZZirbEB8jHJWwpHI4WjkRypdn9jhjzt1cuuFjFwPAHyGHwIW7DKjmvku3AEgLSvfc6Y6z+
	h/ZVhWyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlpn-0000000DHl7-0Yr4;
	Wed, 16 Dec 2026 10:02:07 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlpj-0000000DHjo-3nLM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:02:06 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so10214165e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 02:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797415322; x=1798020122; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=629TDcVckIeDDzZbSWnG190huwP/WfvnchOjgJRRLNk=;
        b=Vx9a+QvxJXcoNY21v1ChxQhujr8dxBvbrOT25LvNp5LpL8m/td/m0OiwUDd2YMoLEe
         qq+eD9ITmGoLXUuvGaRduLFkd3d8NwskPtvt0QfrBa5MdBJqjyCnRI3YAwnnfGcas8+M
         h18Iad6m/oW3RV4EM1SjQCdt7IjXgpQaPynKtEoVx97vEFp125BCMYACHsvc6FjF5EfA
         AkkZMHUt6/StH6OmNlj0LdhCJVuF5B0oclQioG3UtW54kXwND/uoFBRnOdbIsyHF1J3b
         GzZUB0+t/Sw163brft8eXM2FrQ1klxsi7voEQNBoBWKb+ICTuZxSdu0tRa3nwoC8zoTg
         /snQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415322; x=1798020122;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=629TDcVckIeDDzZbSWnG190huwP/WfvnchOjgJRRLNk=;
        b=cQ/nUkBiMSLjjqsIuGdx8+N1J/0u/fXR5zW5f0LTr/HIt1JmrFAni7+6DuCgFyofsF
         emXYPsHF+DUCktzd4CJH6+ONvIJqSmbO+H6PiQOig2KU6BTmRNcI6OQbSaS8g2iICHOm
         5nNRpzO7RWNhlI6APQ+Zag1C1ol2v+QWWN8Rx6P5LKnuqQ/HxF5lE9e0IO4ygOJv1ySP
         d4pwPK9qRWYWAzBYfYJfM097gGdSmj4DaOrcpSmt5aHaTLhcCbvpRYi9S0HqnzduSflh
         aNpWXh9oJyi+BuzSYNVb544Hqc/8Hrs9ZdCXbWX43YqHrQiz+umnwcZau+Riv8vn4vvt
         UV+Q==
X-Forwarded-Encrypted: i=1; AL+hErHICjyJGCB/50uNhxm8FfEbXUU1P8R7M4ctFXptkotUDqxWCpJ0HUiL+DVdWNsO7/iyRa5r+kdodcICwOWvouTk@lists.infradead.org
X-Gm-Message-State: AB4q+uEZir9Jn2xToq4xx5wCEdx/3bRw1D27iCY81Lg+GxY6LiYVoPRb
	Ud8tPKisk97JNGcp8btZbMNZsdxT39/r902KkwRiubPeWBMcaEahvoARtWpcFxUi1Ho=
X-Gm-Gg: AZFdTZdE9sqAGRF9oeAoD/o6mBLBG1VstxWbrLIvZrbqpLDA/dyOOwJDumGaRGWD+W5
	0Vii4jiDMzHSVhKVuOzwMLTaonKua6LPxFWU2CM9Tly6m+8G8fwTrvR9VKPP6tREQLZI19bmKov
	vpfgYqPsQML+wDR2t3hXEAgBJu3hdF5MltHcOD5fg6ntskKXfSayVmdbmqkpOCJfhQA1EalXC1u
	5nriTbbTp9ujbL74mHcWvonvgve0t2l5oPvPpJJInewl5unA/Xm6vpbpvnnRpjLg09KYmUvl2jB
	SmtnINopcueFk7cB2UKEcYrmH7fqSVBAe2XW4UExnKGkZ4ZegYa/PB1gvRsfYhDhEi98WMlqNAm
	fyk2ta4pg1XvhKOYJuDiuxIUe5aODTWAXlOF+hj8kOyWwcuApt0mjLaTOF59zyYb1V3APmxqLH4
	LW2WPJ2MZhp70K0qnP8YYnXS6AaV1qHWW7EFzyrRfPltPmmaTSNr1ygnWzNYDirh6q/PUXkfwFq
	9gQ0RPEQIJ0QnSw30gN2hvVK/midVrfFelXw4/kx/bWG2un+BjUuo7h/dsUioBmI5HSAEbOqC89
	R5l8sbr3gkYQ/MTrAYuNEqd42mgXZ8i6PAmXcrRxrtQboJ03GZTW7cTpyx1kylA=
X-Received: by 2002:a05:600d:6504:20b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bd92d42d53mr27060465e9.27.1797415320527;
        Wed, 16 Dec 2026 02:02:00 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm4597694f8f.32.2026.12.16.02.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:02:00 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v2 0/4] KVM: arm64: vgic-v2: Don't emulate GICV accesses
 for a VM without a vgic
Date: Wed, 16 Dec 2026 13:01:26 +0300
Message-Id: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOwQ6CMAyGX4X0bA3rVNST72E4wChQD4AbLBDCu
 7vhyYOn5mv/fvlXcGyFHdyTFSx7cdJ3AeiQgGmLrmGUKjBQShdF6oS+EYOecLD9vGCVkSZtsjA
 VhJ/Bci3z7nvmX3ZT+WIzRklMlIVjLG3RmTaufnXxGEOtuLG3y97Kqyj7V8ArVHitsptRda11e
 n4MbPl95Anybds+47qdNeAAAAA=
X-Change-ID: 20261214-vgic-v2-proxy-d72323c7d721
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
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_020203_975873_66C1FA5E 
X-CRM114-Status: GOOD (  12.92  )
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

The vgic-v2-cpuif-proxy code was emulating a VGIC that didn't exist.

In my first version, I fixed this by checking that the gicv_model was v2.
However, the more complete fix is to set the gicv base addresses to
VGIC_UNDEF_ADDR earlier (instead of leaving them as zero).  That way
they aren't a valid address when we don't have a GICV.

I'm still sending the original patch as patch 2, because it's the right
thing to do, but the real fix is in patch 1.

I also added two bonus fixes (patches 2 and 3) for the vgic-v2 proxy.  I
was planning to send them later, but I realized that if I didn't send
them now then Sashiko was going to find the bugs and complain at me.

---
Changes in v2:
- Add new patches 1, 3 and 4.
- Link to v1: https://patch.msgid.link/20261214-vgic-v2-proxy-v1-1-8d79c1ff3305@pereq.eu

To: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
To: Joey Gouly <joey.gouly@arm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
To: Zenghui Yu <yuzenghui@huawei.com>
To: Catalin Marinas <catalin.marinas@arm.com>
To: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>
Cc: Clément Blaudeau <clement@cryspen.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: kvmarm@lists.linux.dev
Signed-off-by: Dan Carpenter <dan@pereq.eu>

---
Dan Carpenter (4):
      KVM: arm64: vgic: Set the GIC addresses to VGIC_ADDR_UNDEF at VM creation
      KVM: arm64: vgic-v2: Check VGIC model in __vgic_v2_perform_cpuif_access()
      KVM: arm64: vgic-v2: Fix __is_be() for EL0 accesses
      KVM: arm64: vgic-v2: Sign extend GICV reads done with LDRSW

 arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c | 13 +++++++++++--
 arch/arm64/kvm/vgic/vgic-init.c          |  2 ++
 2 files changed, 13 insertions(+), 2 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-vgic-v2-proxy-d72323c7d721

Best regards,
--  
Dan Carpenter <dan@pereq.eu>


