Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1257C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 21:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=av/kofH0;
	dkim=pass (2048-bit key) header.d=fel.cvut.cz header.i=@fel.cvut.cz header.a=rsa-sha256 header.s=felmail header.b=o9/sOmV5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:In-Reply-To:References:Cc
	:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2SYBiG891qYeFIfb5Xp7TfG0sCGCj5ZcgFRUzuv57iM=; b=av/kofH06YVCmEt6+ILRQI9su+
	1GpepIZQLeOM3mSc4VRSchmuYLfhOZu2+y5czY6GHjn6HPMeTZCVHrGn+MrUukhXA6fgMdUqreZ83
	JBjSWDkgt0N/vaeZK39GUGrLQ09C65VDT4TPvbBrdDynwQ4VTPU7bysA+6DYjy5is0MjL0SMu7U/z
	60YxSdCWpEMxBh07b2OSw2UDk9v/8RbrVj9QyWmBA2hypZMvUVq/rCnmz4qDFNnQ5lDf/OTMmwZ4l
	uoR9tfrZV8CVSPpRg9pnCURt7Z0MdI32oOYK9tw7JdfDrZ7yyY7NfBUEMKYL4oqJFDfySqFZsFWyo
	7jp1rnWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZb33-00000001Zn2-3tv0;
	Fri, 04 Dec 2026 21:42:33 +0000
Received: from smtpx.feld.cvut.cz ([147.32.210.153] helo=smtpx.fel.cvut.cz)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZb2t-00000001ZmR-2lhr
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 21:42:32 +0000
Received: from localhost (unknown [192.168.200.27])
	by smtpx.fel.cvut.cz (Postfix) with ESMTP id 9CA6F416F1;
	Fri, 04 Dec 2026 22:42:16 +0100 (CET)
X-Virus-Scanned: IMAP STYX AMAVIS
Received: from smtpx.fel.cvut.cz ([192.168.200.2])
 by localhost (cerokez-250.feld.cvut.cz [192.168.200.27]) (amavis, port 10060)
 with ESMTP id cDjQnof460db; Fri,  4 Dec 2026 22:42:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fel.cvut.cz;
	s=felmail; t=1796420534;
	bh=2SYBiG891qYeFIfb5Xp7TfG0sCGCj5ZcgFRUzuv57iM=;
	h=From:To:Subject:Date:Cc:References:In-Reply-To:From;
	b=o9/sOmV5L8iwv724E6M7achy4lBIgdxfd8hoZMCcblVFK3ktXObIoQtgaGfIFS8nb
	 Il9zQxVBHZNSBUPSTpTgymHY1pl8CmoBMMmQ18C4N0X+3Bf+OMRK4Qtlrvxm8UiSaT
	 RIlTFPuAovxVtvT+ikLkbAckqkc55xUzyOS91N50RW8JoIvL+tShY9PDPBBBkG3FXt
	 ev+i8fT7rqIRgQL6sWXrK3j/Q3DCR7wEphxj74xfh5aUwaEJA/4nn0xCE+GZaIkQ0n
	 zVeT37oiBclseFMDxPUZiBFic0E7pvjmqJwtn4RGLRuHKSgkjzK/AmXelXW0Lt4GnA
	 oFFosw97rG8Sw==
Received: from [147.32.86.179] (unknown [147.32.86.179])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pisa)
	by smtpx.fel.cvut.cz (Postfix) with ESMTPSA id 2F33A4191B;
	Fri, 04 Dec 2026 22:42:14 +0100 (CET)
From: Pavel Pisa <pisa@fel.cvut.cz>
To: Patrick Zhang <patrzhan@amazon.com>
Subject: Re: [PATCH v3 0/2] can: enable NAPI before starting the controller in two drivers
Date: Fri, 4 Dec 2026 22:42:13 +0100
User-Agent: KMail/1.9.10
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>,
 Vincent Mailhol <mailhol@kernel.org>,
 linux-can@vger.kernel.org,
 Ondrej Ille <ondrej.ille@gmail.com>,
 Harini T <harini.t@amd.com>,
 Michal Simek <michal.simek@amd.com>,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261102230339.1260288-1-patrzhan@amazon.com> <20261201212436.1669947-1-patrzhan@amazon.com>
In-Reply-To: <20261201212436.1669947-1-patrzhan@amazon.com>
X-KMail-QuotePrefix: > 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <202612042242.13230.pisa@fel.cvut.cz>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_134225_155820_74907C9A 
X-CRM114-Status: GOOD (  14.84  )
X-Spam-Score: -5.4 (-----)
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Patrick,

On Tuesday 01 of December 2026 22:24:36 Patrick Zhang wrote:
> On Mon, 2 Nov 2026 23:03:37 +0000, Patrick Zhang wrote:
> > ctucanfd and xilinx_can open the device in the order "start the
> > controller and unmask its RX interrupt, then napi_enable()".
>
> Gentle ping on this series. Patch 1 has Acked-by and Tested-by from
> Pavel, patch 2 has Reviewed-by from Harini, and the netdev AI review
> has no open items on v3. Is there anything else you need from me?

I can confirm that the patch is applied on our can latency
tester with CTU CAN FD from our last iteration for every
highly test series on mainline and RT stable and we have
found no related problem.

The lines

Applying: can: ctucanfd: enable NAPI before starting the controller

are there in

https://canbus.pages.fel.cvut.cz/can-latester/

in the log on bottom

There is problem with IPv6 connectivity because due to
attack I have been asked add strict nftables and
for some reasons we gen dynamic public IPv6
instead of assigned ones so I need to solve that
with our admins...

But I agree that patch is needed for stable setup
when the bus is busy.

Best wishes,

                Pavel

                Pavel Pisa
    phone:      +420 603531357
    e-mail:     pisa@cmp.felk.cvut.cz
    Department of Control Engineering FEE CVUT
    Karlovo namesti 13, 121 35, Prague 2
    university: http://control.fel.cvut.cz/
    personal:   http://cmp.felk.cvut.cz/~pisa
    social:     https://social.kernel.org/ppisa
    projects:   https://www.openhub.net/accounts/ppisa
    CAN related:http://canbus.pages.fel.cvut.cz/
    RISC-V education: https://comparch.edu.cvut.cz/
    Open Technologies Research Education and Exchange Services
    https://gitlab.fel.cvut.cz/otrees/org/-/wikis/home


