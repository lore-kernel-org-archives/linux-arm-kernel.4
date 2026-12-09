Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4742F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c8IiCm5k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fo7FDNx/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+qoApDI7wwDWjyZVI7OJXF5btxXXC/OtQXWBO98BuJw=; b=c8IiCm5kVdu/JiGU2E2l+pNuwA
	4dyO+wViPaDm5jYtmuQV7Ck5ciVeq1SuDYCC0mwz7btD+ArIuslYdUX1JM5BuWJt+LLPbc1Uk0NZz
	Kkt2ISc0UTxkvuixg+/2ULJtauneTUmmkdcpTEVezdn70/7peIfmUJs6QE6QKs2awAqo+HmxZdqLK
	Fa7IQ4/7fOpiVNlaa1/pgSZpwRV9PcLCLOA5OmuwB/puAPaKFAyA4mkxUhEvTHmTefsbu82QmyLld
	jJDnDGpAwAdWtKB+iPBnJoRJojUvVT7HPREBWIY6cHpG7cxTtM2AUIoxTeGz3sNfpEW9bcJiBaQOD
	pVgfhxQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOZG-0000000DHM7-3ZFT;
	Wed, 09 Dec 2026 20:47:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOZG-0000000DHLX-0RCC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:47:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F68160D4E;
	Wed,  9 Dec 2026 20:47:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E76BF1F00A04;
	Wed,  9 Dec 2026 20:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849233;
	bh=+qoApDI7wwDWjyZVI7OJXF5btxXXC/OtQXWBO98BuJw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Fo7FDNx/qKoEY2tZ5mXcRCGyE8A7vVh8TZQjBkKFQg1fLUsdpHZuyDWmigTxCndTL
	 EF6N4KPFbCFRHR+PeqRZ0xfc+AWDOY0W/59Bt0KonPlWOG6cw0vjbPMzkbzXrblnUd
	 8uGiYyFXEOBehjg7UZaaky3KekSmW5W7UNwlco5bqglMenG+etDR+IrvsEn1IxsU3i
	 eFma3yJyYeD5YaoOSx/I9EF1Y+iT/4/jdp2fiI7mtbauIHqhAQSYJwC6NcW1SJJE2S
	 3Wp4AoIsldYtGkIftApuwE5IHc/yqWBp3NHjeQYsA5ItvOBWwjvG1zbHM8hh4zxCai
	 lWUIUy9MDlzmw==
From: Thomas Gleixner <tglx@kernel.org>
To: Sascha Bischoff <sascha.bischoff@arm.com>, Marc Zyngier
 <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Radu Rendec
 <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, "Rafael J.
 Wysocki" <rafael.j.wysocki@intel.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Fuad
 Tabba <fuad.tabba@linux.dev>, Sascha Bischoff <sascha.bischoff@arm.com>,
 Sashiko AI <sashiko-bot@kernel.org>
Subject: Re: [PATCH v5 00/13] irqchip/gic-v5: Fix misc IRS and ITS host
 driver issues
In-Reply-To: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
Date: Wed, 09 Dec 2026 21:47:08 +0100
Message-ID: <87jylii3lf.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09 2026 at 16:40, Sascha Bischoff wrote:
> The series is based on v7.4-rc6.

Groan. Patches for irqchips are based against tip irq/drivers and not
against whatever you pick and chose.

You could have spared me to figure out why patch 8 does not apply and
told me that there is a resulting merge conflict with Linus tree.

Yours grumpy



