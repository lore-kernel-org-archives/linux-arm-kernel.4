Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5BF606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SeNHuK/2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXKybxZK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DaMSXGUCrCmiBhhIVBgArc8c9WA8oG6AcSqL3U/noAc=; b=SeNHuK/2qYFUdrCZ5muy4EeyAY
	ras1UXRg4R6ktV0U8GTbqRqEgAQ6sasvfFyqg37h1jdnwb5Tq/UYBXEiWuap80cPyXA3+R8zo+RY3
	vFr5+GpL1cL79wP9yjFWY9h8MFz3v0Xj1FV+6Q9mQc6dpHJGJcgOpVGSqzbhXXnk1nZyR89TJ0jUM
	aTCA2qDaaoi+86JiGA1ksfQx+hmpxIh1mqVFZioYkL9AqeGl6sbVhxxVcjtgxRIxz+xuROKWQuDVV
	SdtQMYZYDy7zLhlLmfEN528Ba5ZkurshY140XAnZHjf0qtkDL72/rxW+ExLF5lNsUTqwHSRu76B8f
	0NFCpbVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxvu-00000003xqM-2eT7;
	Mon, 30 Nov 2026 09:44:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxvs-00000003xpg-207P;
	Mon, 30 Nov 2026 09:44:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F0ECF4110F;
	Mon, 30 Nov 2026 09:44:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E081F0089C;
	Mon, 30 Nov 2026 09:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031863;
	bh=DaMSXGUCrCmiBhhIVBgArc8c9WA8oG6AcSqL3U/noAc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=JXKybxZK+wHUoBZWGY6TGgZO7eCCQBZSkwUHiCac6Onk+yu5YK/viRGQfHiOU1RMd
	 B+ltSz3DYtR55EQQAf+JUyCFS2MGnt/tVciHEXJ+Vcq1ZTbQAJLWD7OVbWGLbpOxUj
	 qhsrtGas3xOOIMY0v3oXBYWkXCDhhPA3s8FUT5u1QbfWGEt6MZecp24Z+X271TTpCL
	 ZcSmILcdHEXeAifyr5wcZEzrCSb+++kSWES9W4DPKUvktAu8PtDHCwDvak1/z/oraU
	 JRiyEItvWxI57hnRkcKUa8sy8xe7qLoiCzRFMDjm+4RfGSqZaaFkwli3Xj3SzKps5k
	 LZR9XXp202dKQ==
From: Thomas Gleixner <tglx@kernel.org>
To: Han / =?utf-8?B?7ZWc7IOB7JqwU2FuZ3dvbw==?= <sangwoo.han@nearthlab.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>, jim2101024@gmail.com,
 florian.fainelli@broadcom.com, lpieralisi@kernel.org,
 kwilczynski@kernel.org, mani@kernel.org, bhelgaas@google.com,
 bcm-kernel-feedback-list@broadcom.com, robh@kernel.org,
 linux-pci@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Inochi
 Amaoto <inochiama@gmail.com>
Subject: Re: [PATCH] PCI: brcmstb: Reserve only the MSI vectors that are
 handed out
In-Reply-To: <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
References: <CAFg7d9becn9_=ZzNwQ7bSBBNid28t_RnofL-Vb1cZVHVHxS9fw@mail.gmail.com>
 <20261013160612.GA1522005@bhelgaas>
 <CAFg7d9a2p2jtGyThS1M=2ZFDX0y5rpSK3H34ZuTz09R5r_ff0A@mail.gmail.com>
 <87h5i3xael.ffs@fw13> <87fqxbwla2.ffs@fw13>
 <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
Date: Mon, 30 Nov 2026 10:44:19 +0100
Message-ID: <87qzg2r6vg.ffs@fw13>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 17 2026 at 11:39, Han wrote:
> Hi Thomas,
>
> Thank you for the updated patch.
>
> I will test it on the BCM2712 with the same setup as before and report
> back within November.

Gentle ping. November is almost over. :)

