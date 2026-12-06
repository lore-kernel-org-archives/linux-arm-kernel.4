Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B14606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 23:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sS9zeLBN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOUzkc2g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BSa0SMaDIoZNRlTlzVs6pcZatQiuZ0oo1+A2rMolTjE=; b=sS9zeLBNK0MJAP
	xup7SAM9JG+uoPhXb1O9Bm/0XY25DO9r158vvUCQW/2xRhGehBww2itvrYGKD88h0ZRV1PCSTlY0E
	3l9QNYGVxznS5cBiUsNFmwADAPlDCjaQ9O11fQo47F/VWh7nV4jDPCry8V91IjeluZ8HDLEZAla+P
	e9XFTeZvoz1XbtkhRPsQStrj3GCQJwSeRLrATUoMPhFEn8gF8u4vw/IRf+HAPnlmWBhgR8orSDguY
	8ZyZI2ex8H+iSL+a61z2hOM1P92//8J5Yl6RipCVL/nQ5FaMhHLeU/Q03KcRCbk9NPdh59X8m+FaC
	T+ys0qXo7GHhp03ru+Ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLKj-00000004ES4-0asz;
	Sun, 06 Dec 2026 23:07:53 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLKi-00000004ERy-1BhT
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 23:07:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B047611D3;
	Sun,  6 Dec 2026 23:07:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B5D1F0093B;
	Sun,  6 Dec 2026 23:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598470;
	bh=BSa0SMaDIoZNRlTlzVs6pcZatQiuZ0oo1+A2rMolTjE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gOUzkc2gWD6r52ZRf1v13bYdiyEBi/uBYAMPITEiBxQH6ftGv66y3ZhaZa5gDR5SX
	 pbnhONB8iBAnd2LwaR7Kxh6OUoneV9k8FeVLA26xC1kid0zwAEOl78klPKpeYo6rMx
	 7qEKUaPLT3eyDb3TB3rtpEsu1eJtQJel4fa298mCenDhYueEoOVnTFtN8AFs4QV70S
	 nb96sNKHw2Nc6J1lWvoAvC0e7rwh9d+MAV2JQpk7O0FVGKFKn6EP0dpHISsy+M3Ehv
	 us1fq40YriITY4Wf+Wb9CGKnmng6BA9PZEs6URkoyAE3a5n/8xg9n70VlvfbivjcBS
	 G3LG2PKZWq6kA==
Date: Sun, 6 Dec 2026 23:07:41 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: linusw@kernel.org, andy@kernel.org, antoniu.miclaus@analog.com,
 asahi@lists.linux.dev, bp@alien8.de, brgl@kernel.org,
 dave.hansen@linux.intel.com, dlechner@baylibre.com, j@jannau.net,
 lenb@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-gpio@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-iio@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux@roeck-us.net, mfd@lists.linux.dev,
 neal@gompa.dev, nuno.sa@analog.com, pv4k@odayny.com, rafael@kernel.org,
 sven@kernel.org, x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Message-ID: <20261206230741.12ba0f93@jic23-hlaptop>
In-Reply-To: <20261206021522.5225-1-atharvatiwarilinuxdev@gmail.com>
References: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
	<20261206021522.5225-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat,  5 Dec 2026 21:15:22 -0500
Atharva Tiwari <atharvatiwarilinuxdev@gmail.com> wrote:

> > I see there is a precedent for free-fall and shock detection being reported
> > like this in the ADXL372 driver.
> > 
> > Still I'm a bit confused: is it *crystal clear* to a userspace consumer what is
> > going on here?
> > 
> > Have you (or anyone else...) considered just adding IIO_MOD_FREE_FALL
> > and IIO_MOD_SHOCK_IMPACT? Wouldn't that be easier to understand
> > that this dubious use of IIO_MOD_X_AND_Y_AND_Z and
> > IIO_MOD_X_OR_Y_OR_Z?
> > 
> > (Really a Jonathan question but I wanna raise it, perhaps existing
> > drivers like ADXL372 would need to be changed because two wrongs
> > don't make one right.)
> > 
> > The orientation thingy I don't fully understand, we usually deduce orientation
> > from gravity and a mount matrix translating it such that you can see what
> > way is "down".
> > 
> > Yours,
> > Linus Walleij  
> 
> I did some variations of what you're suggesting in the previous version of the driver:
> 
> https://lore.kernel.org/all/20261029085504.3547-6-atharvatiwarilinuxdev@gmail.com/
> 
> But Jonathan said that I should use IIO_MOD_X_AND_Y_AND_Z instead of custom interrupts, so I removed it.

This is how it tends to be implemented in practice though there are other
variants of impact detection. Freefall is always all axis acceleration magnitudes
are simultaneously below some threshold.   Where possible I prefer to
describe what is actually being detected rather than the vague naming
of these events we get otherwise.  Given the conventions are old (go
all the way back to the first IIO accelerometer drivers) I'd hope
userspace figured it out by now. In practice, the kernel is generally
too slow to do anything much with these anyway (as it was about parking
disk heads before the laptop hit the ground) so they are kind of there
because the data is there rather that because it is that useful.


> 
> And as for your orientation question, I can't really tell you because I don't know either.
> The names were taken directly from the macOS driver,
> and when testing I wasn't able to get an orientation interrupt at all,
> so I can't really tell what it means.

Orientation is a less obvious fit.
       case SMC_INT_SMS_ORIENTATION:
               code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
                                         IIO_EV_TYPE_CHANGE, IIO_EV_DIR_NONE);
               break;

Normally that's just a course threshold on a specific accelerometer axis and
so has a clean mapping.  Might as simple as whatever axis is normally down when
laptop is on the desk has a reduction in magnitude to the point that some other
axis must be 'more down'.

Do we have any info on what triggers it in this case?  A bit of experimentation
on moving the laptop through various orientation changes might allow it
to be figured out and perhaps we can map it to something simpler!

A directionless change event on 'something' is rather non obvious.

There are a few events that are really non obvious mappings due to complex
maths (double tap for example) for those we have no way to describe them
generically.

Here if we were to have an ORIENTATION event, it could mean radically different
things on different devices, hence we need a more precise definition if possible.

Jonathan




> 


