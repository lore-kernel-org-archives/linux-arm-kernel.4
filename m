Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BBF606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t62UYAX7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeyRWT+U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dVoiYRuMK20rI24w2hrysjNjSGJnOKCRC/QD9MSE4Us=; b=t62UYAX7LDgy7ltub30YHMph9N
	DpQE1SLgEc5HMUslHmZ9wHQOdQjbPK4SHIdfV0N0P+CDZ2uVpyNyWf25lBzORHEMyMNrT4KQg6/BP
	5bU0XVdedmQvSaj3V2q4hzYi1dtLvFbMFKBjCXwYcpNTMZwZF1oOSbgx8R3zOPmOTi57jWIhuX3ae
	5G71v2WElKIVhHUWAa9ZM96pVIeHd6RL4k4Mt9h99KaJVb0OdV0n6+1QM3XLUYSsiLaM9o97FT43b
	vqx6QjNbGA2MAERJLXwNp1MCxtzfG/GZcLVPBuIUwmGGyYXEnmclrMWkfhXsDHmKjaE0dSNZh/Rjz
	JgAON+2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapgr-00000008OxW-0ktO;
	Tue, 08 Dec 2026 07:32:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapgn-00000008Ovx-3U5z
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 07:32:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4544941A68;
	Tue,  8 Dec 2026 07:32:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7901F00A13;
	Tue,  8 Dec 2026 07:32:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715161;
	bh=dVoiYRuMK20rI24w2hrysjNjSGJnOKCRC/QD9MSE4Us=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=CeyRWT+UqoSsOLDb5Yk3CZMS0WJeRq+nesrbdkzrMut2jA1aZm+H2N1Ay70Yinu7r
	 pCSAOF6bP78/XQC/wzii/3MtF7AExKIl1BZRhhk1N40gtZNUvuKrqOtT+C7PjUnPET
	 Hsv7D6AsVwGrUGcsZ53kx2AnhomQcdMYNtaKfkIf2SFtEb+R5DFZOmtynzbnlEzgUO
	 TwS3OvzMb9qnCecZEWDITLzR6tkS7v5XNY3XjTHopmwWSj8Bq1Z6/2CJnEw2nizUQx
	 nKk4TP5Aiq/cmEKsCGQJttvWfxWZzgxnRKjep/IX4TvyJZzKiBoxlB9kC5bfw599p4
	 H1Xt2v1aSd20A==
From: Thomas Gleixner <tglx@kernel.org>
To: Sascha Bischoff <sascha.bischoff@arm.com>, Marc Zyngier
 <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Radu Rendec
 <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, "Rafael J.
 Wysocki" <rafael.j.wysocki@intel.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Fuad
 Tabba <fuad.tabba@linux.dev>, Sascha Bischoff <sascha.bischoff@arm.com>,
 Sashiko AI <sashiko-bot@kernel.org>
Subject: Re: [PATCH v4 00/13] irqchip/gic-v5: Fix misc IRS and ITS host
 driver issues
In-Reply-To: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com>
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com>
Date: Tue, 08 Dec 2026 08:32:37 +0100
Message-ID: <877bhkjkh6.ffs@fw13>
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25 2026 at 14:40, Sascha Bischoff wrote:
> This series fixes issues in the GICv5 host IRS and ITS drivers.
>
> The ITS invalidation serialisation fix addresses Sashiko's report of a
> race between event and device invalidation commands [1]. The other
> patches fix IRS allocation and routing, ITS table selection and cache
> maintenance, ACPI coherency handling, and resource cleanup. The IRS
> synchronisation change prepares for upcoming KVM callers.
>
> Since v2, Fuad reported missing cache maintenance and L1 invalidation
> when allocating an L2 device table, as well as unsafe table cleanup
> after a hardware timeout [2]. This revision includes his L2
> device-table cache-clean patch and fixes for L1 invalidation and the
> host ITS timeout paths. The L2 IST timeout patch is deferred at
> Lorenzo's request while he reworks the approach.

I wanted to pick this pile up, but stumbled over the following:

    1) All but patch 3 have a Fixes tag

    2) Patches 4,5,6,8,9,12,13 have a cc:stable. The others not..

That's confusing at best and I have no idea what's the plan here.

Thanks,

        tglx

