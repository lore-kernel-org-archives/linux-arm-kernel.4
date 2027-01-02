Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DEB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZehN9C8e;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gzKK+SJK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HFJ1sNYJL7dOnzX0EbiMx3GQia+GJ8vTfdpFFl7YoLY=; b=ZehN9C8eYG1lj6nABZRZ5kBUxR
	BOmWEKFUhkaSJccflzTYO0K9ofvyweAcgRmfWBVFhUpMjKppz0Aue+jeSpk2hi46mUSCnHEzcAs73
	uOp0XBMPDrlyVIY9GXJg9guntzsjp6ELZVVAyxs6heKTRbyNS6YJ9POJp9kca+VYYonwWYihNgvss
	8EOQAHVihN0umn6TvNDgbvonbHMEsggmKXPQvlvyC3tMrTLHSdiC5FLwh1+C4ShkLONYSdsb6z39e
	CsuuBGiHpxZfm3ud2r0J2TeTpklXWTEyYlCf7YHxqNX9d+PjCWwpieca99o+FMrHZLVmUDqVa8HQY
	Gn6craNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3oR-00000002nTY-22bS;
	Sat, 02 Jan 2027 18:26:43 +0000
Received: from out-156.mta0.migadu.com ([2001:41d0:1004:224b::9c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3oO-00000002nSp-1oZo
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:26:42 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=nppApprOkixEOBXLbXgU7IOfbHa2uvOG8uwlUFizdaA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798914396; v=1; x=1799519196;
 b=gzKK+SJKyfvnZDvpw9F0tUDCKd+Rbv2KkguSC81cZwpaE3Zdo6hcgYViJdK+CzV7wMkRyLkb
 ovsrXAwGhHZ9xE3X2b68n2CrlgKcR6QJfVYsVdyQaOqmukRvsPtPiAEAuaBu4z6O2+OQCs3csps
 jP8951Ov1/PYiqU1JIReLXaM=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 1306d1570a036119;
	Sat, 02 Jan 2027 18:26:36 +0000
X-Mizu-Trace-ID: 1306d1570a036119
X-Migadu-Flow: FLOW_OUT
Date: Sun, 3 Jan 2027 02:26:25 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Stanimir Varbanov <svarbanov@suse.de>
Cc: Cheng-Yang Chou <yphbchou0911@gmail.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rpi-kernel@lists.infradead.org, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, Jean Delvare <jdelvare@suse.com>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, Stefan Wahren <wahrenst@gmx.net>, 
	Saenz Julienne <nsaenz@kernel.org>, Andrea della Porta <andrea.porta@suse.com>, 
	Phil Elwell <phil@raspberrypi.com>, Jonathan Bell <jonathan@raspberrypi.com>, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>, jserv@ccns.ncku.edu.tw
Subject: Re: [PATCH 0/4] Add Raspberry Pi's RP1 ADC
Message-ID: <20270103022000.81f4@ccyhp.duckdns.org>
References: <20250925000416.2408457-1-svarbanov@suse.de>
 <20261208222326.Gc84b@cchengyang.duckdns.org>
 <9df1cbb1-0fb2-4d4c-b243-d761173d7419@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9df1cbb1-0fb2-4d4c-b243-d761173d7419@suse.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_102640_964708_17199CE7 
X-CRM114-Status: GOOD (  17.05  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stanimir,

On Wed, Dec 09, 2026 at 12:03:23PM +0200, Stanimir Varbanov wrote:
> > Are you still working on a v2 of this series? If not, would you mind
> > if I picked it up? I happen to have a RPi 5, and have a v2 that
> > addresses Guenter's and Conor's comments on v1 and rebases these them,
> > and I would keep you as the author of the patches.
> > 
> > The v2 also adds a MAINTAINERS entry for the driver and the binding,
> > with both of us as maintainers. Is that OK with you? If you would
> > rather not be listed, that's fine too, thanks.
> 
> Yes, I'm fine. Please take over the patch-set.
> 

The RP1 ADC series has changed a lot since your v1, mostly from the
review comments. Would you mind if I change the author to me for
patches 1, 2 and 4, and list you with Co-developed-by and your SOB?

I said I would keep you as the author when I picked it up, so if you
prefer to keep it that way, that's fine too, thanks.

-- 
Cheers,
Cheng-Yang

