Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD10A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 01:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xN2wTj94;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guxXBCIx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t5ZINI7+1SZ5DcyQstXTHVcfV8jsBwFbot+p3FGV7pA=; b=xN2wTj945knjTE
	KQBmWWpsCWrxE9gCL6Ece5Ivr6PKmNiTdAVWuZEaKIkSC+Ihs5PZ9qMPVZalr4Fi02lsTMSFafviT
	0rT2C40TqCFhPChplIGE0qWP4ZzFplqfv7ftLciVSU5p0Q1vpOkEXNFQx/LgwiZ4aIuM14DJOY/jL
	WZ6gAzlupu5JLPDE+kvjG72kTuoFx99ZwjQzk1Oh2Fwu3H/X8yiNwLCJwjNz7RpBTTCwR4S7w6uu+
	6DbW4ILUaxxVewNaZ71XVxG+jZlcjMvLfa2ZY8sgorUAfZ6+PKSMy/0NaCrKF9yxo57N8yfGST34v
	/gjhfOi7FIo7hJRK/4Xg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbT0d-0000000DdXp-3UOs;
	Thu, 10 Dec 2026 01:31:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbT0b-0000000DdXh-2j6H
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 01:31:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 066DE411DB;
	Thu, 10 Dec 2026 01:31:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B553E1F0092B;
	Thu, 10 Dec 2026 01:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866304;
	bh=t5ZINI7+1SZ5DcyQstXTHVcfV8jsBwFbot+p3FGV7pA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=guxXBCIx31rhj2Y4afaL6tCHWpm7BvTHFFSwPiSC8f1B9X1+g1cVb/bRlO8yxqDE0
	 LkEDowXjQqHaVizX7PRmPqVWKQml7dgzkZXzZaKW3vOOisfFTWvycZ7IRBXvzbLOjI
	 TlQLwt3NZhwWN2a1103C0AfRL8Foo4XtTqxn4/rRzGAEdYM3DvovOvXlqqICbLrBUD
	 KRzn8+AASVLw1AJoUnRA8vWoJ00hGhafWLLP/d5jFWZj5U2jmpOeEHbaK16OX2hkQN
	 Q0hIr313WkDaJCqKXFMRDwfwJ4azFWpiBA8eYHEo+9rnxKsNZD3rBZev3gPTX+r6xy
	 jnuWskrWyf/aA==
Date: Thu, 10 Dec 2026 01:31:34 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: andy@kernel.org, antoniu.miclaus@analog.com, asahi@lists.linux.dev,
 bp@alien8.de, brgl@kernel.org, dave.hansen@linux.intel.com,
 dlechner@baylibre.com, j@jannau.net, lenb@kernel.org, linusw@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
 linux-hwmon@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-rtc@vger.kernel.org, linux@roeck-us.net,
 mfd@lists.linux.dev, neal@gompa.dev, nuno.sa@analog.com, pv4k@odayny.com,
 rafael@kernel.org, sven@kernel.org, x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Message-ID: <20261210013134.03d738f4@jic23-hlaptop>
In-Reply-To: <20261208091538.5389-1-atharvatiwarilinuxdev@gmail.com>
References: <20261206230741.12ba0f93@jic23-hlaptop>
	<20261208091538.5389-1-atharvatiwarilinuxdev@gmail.com>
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  8 Dec 2026 04:15:38 -0500
Atharva Tiwari <atharvatiwarilinuxdev@gmail.com> wrote:

> > Orientation is a less obvious fit.  
>        case SMC_INT_SMS_ORIENTATION:
>                code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
>                                          IIO_EV_TYPE_CHANGE, IIO_EV_DIR_NONE);
>                break;
> 
> > Normally that's just a course threshold on a specific accelerometer axis and
> > so has a clean mapping.  Might as simple as whatever axis is normally down when
> > laptop is on the desk has a reduction in magnitude to the point that some other
> > axis must be 'more down'.
> > 
> > Do we have any info on what triggers it in this case?  A bit of experimentation
> > on moving the laptop through various orientation changes might allow it
> > to be figured out and perhaps we can map it to something simpler!
> > 
> > A directionless change event on 'something' is rather non obvious.
> > 
> > There are a few events that are really non obvious mappings due to complex
> > maths (double tap for example) for those we have no way to describe them
> > generically.
> > 
> > Here if we were to have an ORIENTATION event, it could mean radically different
> > things on different devices, hence we need a more precise definition if possible.
> > 
> > Jonathan  
> 
> I did not get any orientation interrupt at all, i am just as clueless as you are.
> It might be that the interrupt is only available on even older macs, But I can't really
> confirm, As I have no way to know.
> On macOS Any SMS interrupt just notifies the AHCI driver and prints the interrupt's name as debug info
> 
> I have tried:
> 	- Setting the mac upside down
> 	- Setting the mac sideways
> 	- Dropping it (Created a lot of DROP interrupts and a SHOCK interrupt)
> 
> If you have any other idea's i can test that aswell.

If you can't test it, don't support it!

That works for me and kicks any question of what to represent it as into
the long grass :)

J

