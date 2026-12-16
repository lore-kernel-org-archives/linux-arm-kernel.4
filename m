Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250CF606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0ZMk/5t0;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P6wySy5e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DQB+0I9Mnvo/2N2qaxKI5c6v25HWEM0WJqCKzOEQyR0=; b=0ZMk/5t0kqt3MrI6cvLkY5vGqD
	x4Y04UYQapHUuobKRwYc0Rn8SJJfFF2nUevYuSf6/skHfEV3nujf2DU2+NHXgvH8jB0dK1UfxexvO
	Kd2N/Daq8kDkc9WIunu5qg1x4Ck3Upcm+6ikV3AVu13U2xBWkhiK+BrIN4JJ18ujF2YmPFgfDvS/R
	FtQcBvobnZN+IfHS1gCbZsbd+9lJPFSMbL9OY4Y7ukf6yEZs2xfP0Xs+JnLQhn+jR2X7sE1LRdEMC
	sHooFBBEWO5JXrd3f8yh2wrCmtsaHp2mVFp+Ceyijp3mLkP43NiFg6zO+thHT9faCZTES2j7y25td
	KOZWF0Fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrOz-0000000EFjA-2rzv;
	Wed, 16 Dec 2026 15:58:49 +0000
Received: from out-32.mta0.migadu.com ([2001:41d0:1004:224b::20] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrOw-0000000EFhg-1w47
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:58:48 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=nzEP2tzwE3DqZ/d9zEaGZr8dtE9m2Xbh8FHgGipUJ5A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797436722; v=1; x=1798041522;
 b=P6wySy5ezzTJr466/0ZTBqYDsPEnhE2DvomotbtsAxEDRCHje2m9FPdzYymELfrmTRjKLGLo
 KytbV91zaQpLCdvp89jNumiwD00PRxNYk3xrGS1spQ8GGt2t8sItrXgBNQ1uJf+ecU68+Q1msqG
 9aJ0Sp8SeYN/UxjxQ4aBRe/g=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 7d0a453fe7e0099f;
	Wed, 16 Dec 2026 15:58:42 +0000
X-Mizu-Trace-ID: 7d0a453fe7e0099f
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 23:58:27 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, 
	Jonathan Bell <jonathan@raspberrypi.com>
Subject: Re: [PATCH v3 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <20261216235800.367c@ccyhp.duckdns.org>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
 <20261214165301.24998-3-cheng-yang.chou@linux.dev>
 <ayBRnESegbOh8bm8@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayBRnESegbOh8bm8@monoceros>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_075846_705832_30BB6652 
X-CRM114-Status: UNSURE (   8.34  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Uwe,

On Mon, Dec 14, 2026 at 09:30:14PM +0100, Uwe Kleine-König wrote:
> Hello,
> 
> On Tue, Dec 15, 2026 at 12:52:53AM +0800, Cheng-Yang Chou wrote:
> > +#include <linux/mod_devicetable.h>
> 
> Please drop <linux/mod_devicetable.h>. of_device_id is already provided
> by <linux/platform_device.h> without pulling in all the *_device_id that
> create unneeded build dependencies.

Ack, will drop it in v4. Thanks.

-- 
Cheers,
Cheng-Yang

