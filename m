Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B70606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CPU2a0C/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsjWohm3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=94ZR+Zem7bZSXVcA5Ebk3FzFcwrUc2rM3YO2bEQufTY=; b=CPU2a0C/rwfEYE/zUnFwzRXrL+
	tKjVZx/Qjp0mK9/4LTdUoP1ISZZq6MxjwjLWLREdVbCKfKcnht6tpPYbzIKNAdDShMyaysUboIiom
	ISgwN/VMwhuC8ZyuzUsJCq72fkBY0+qT0YF/FpuCgDhbmRKGMuTUbyHAutHLpAkvTSt5zVOn75d7b
	vTCcYy9N1PWUjpZi+SVkh7dd09qOePhCqD+nHyE9UtI/GYJ5hpE5eXTAMs8zkLcGz5CNOEeEarpjq
	RkmCSzJ+xQmsvcqVLEpgaTsXckM/YQcLsuJtZoIetGKAhsqZXfG7wjtYakPSINF3J9Y86/nslfC6V
	WI+BEC2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafnK-00000007Ife-0S4d;
	Mon, 07 Dec 2026 20:58:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafnG-00000007Iek-1kki;
	Mon, 07 Dec 2026 20:58:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D819362482;
	Mon,  7 Dec 2026 20:58:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF2771F00A04;
	Mon,  7 Dec 2026 20:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677121;
	bh=94ZR+Zem7bZSXVcA5Ebk3FzFcwrUc2rM3YO2bEQufTY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=UsjWohm3f9klxN9fbMZUxj08Y2rJrNUcW6NOjU1A1OPfD4YFhgYZgjdFmk3X9MLtR
	 AmSHry8MommHe5ccOQpMX/w/5bwNZGfQNdLWDdspG62uK/s/N4KK+ZKj23JVZOmtL5
	 Hb7G64+SEeU75F/P4ZOz4jAJKOQtIfZ3FXcxjabNsyHTh7gVNnjH5XwpfIgsXKSc3X
	 nElpTRkOiuK9ccG7vZEJmGGCRVbKqhDAh41bhjE6KpGAiA9yDSUcJNPs/ADdhj+Uqj
	 5RodvRwFEk1jmiBM1i3r1VC5UZJz02xMU82WirC/CO2Mfh1XSTFL/pwgwTMe3RrNic
	 twewLwgvY1jxg==
From: Thomas Gleixner <tglx@kernel.org>
To: Han / =?utf-8?B?7ZWc7IOB7JqwU2FuZ3dvbw==?= <sangwoo.han@nearthlab.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>, jim2101024@gmail.com,
 florian.fainelli@broadcom.com, lpieralisi@kernel.org,
 kwilczynski@kernel.org, mani@kernel.org, bhelgaas@google.com,
 bcm-kernel-feedback-list@broadcom.com, robh@kernel.org,
 linux-pci@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Inochi
 Amaoto <inochiama@gmail.com>, Radu Rendec <radu@rendec.net>, Chaoyong Zhou
 <zhouchaoyong@ruijie.com.cn>
Subject: Re: [PATCH v2] PCI/MSI: Enforce power of two allocations for MSI
In-Reply-To: <87o6awkdw7.ffs@fw13>
References: <CAFg7d9becn9_=ZzNwQ7bSBBNid28t_RnofL-Vb1cZVHVHxS9fw@mail.gmail.com>
 <20261013160612.GA1522005@bhelgaas>
 <CAFg7d9a2p2jtGyThS1M=2ZFDX0y5rpSK3H34ZuTz09R5r_ff0A@mail.gmail.com>
 <87h5i3xael.ffs@fw13> <87fqxbwla2.ffs@fw13>
 <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
 <87qzg2r6vg.ffs@fw13>
 <CAFg7d9bGPzqJ94rAaWMG+ianvWiWyrDRkQyJP9O-TAMwKKqpBw@mail.gmail.com>
 <87jylrnu2x.ffs@fw13> <87wlpljfcw.ffs@fw13> <87o6awkdw7.ffs@fw13>
Date: Mon, 07 Dec 2026 21:58:38 +0100
Message-ID: <87ld60kdtt.ffs@fw13>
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

On Mon, Dec 07 2026 at 21:57, Thomas Gleixner wrote:
> PCI/MSI supports multiple interrupts. The hardware allows to enable up to
> the maximum supported number in power of two steps. Quite some MSI parent
> domains require power of two allocations for that as well.

Please ignore. Picked the wrong file....

