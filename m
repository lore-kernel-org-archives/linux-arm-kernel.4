Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6E5606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 00:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rBuhXq+F;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3VblsRT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8YroR7lcqrT9INWaQ+PHxbfQ+vNj58fhfDwYO0bDjJg=; b=rBuhXq+FcK3NXv
	1HFqf+ndRVEqDQ62JT0H0nwm0O92QsAGr9+reHfdIzpXOeYzvirSgN7/9T8VBvifVBgb51sj/h47P
	PoQATFI4/e/Qi28tCK3/PXr0K9lfieam0mnj+vygMkCQQbxflLJVgXUBcGhqnxG9QACGaCl138FwD
	inSRD3xTKXKjdOf3nhigETp8fr5b30JQAE8hpPhcRH5qCbSLebIO8+Go26w8a0+48vR/XvxoDnlze
	goBcanWaHSvCC/bIa9raS43f/EAsKQINwjyTlZdqSuIrJcxMZkIo9y74aQZUBnTzIBr/6F/WN9NJw
	mwP/V/snUjeJBWYxYr7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSOz-00000001M3i-1oE3;
	Sun, 29 Nov 2026 00:04:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSOx-00000001M3c-2Yck
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 00:04:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5E0DF60623;
	Sun, 29 Nov 2026 00:04:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 406BB1F00897;
	Sun, 29 Nov 2026 00:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910658;
	bh=8YroR7lcqrT9INWaQ+PHxbfQ+vNj58fhfDwYO0bDjJg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=B3VblsRTGKpnaBRG9jzBWTADe2jVfMeUcOHnGql+B+X4yL4vmKeCZGEBnflMDn9Ap
	 ZKg/XEqmTGt+h1/4hz+ANjfqNS+gZULWAFGnJf25tPIIT9VxIRLl0K5R2RGUWvj7Mh
	 P+HVrOnCikEfdo1gYt2ecv2yDnO7gYlpSTeyNVIO6m3+kFj9G0Ef5YiVrVhrDtOpPP
	 4X6x56WO6fsSO+ihjNb71iAA/JawpITiurg4SJdLlgdTC/FfUL2ufumPrRd6/0vxkn
	 Shdku8U9c5M2PfnvA1IAyB7pyGtAVucEuLuFeywAZukIwFrrFbLxqXMKRdeKJKgY78
	 6Bt0AegfoyhZA==
Date: Sun, 29 Nov 2026 00:04:10 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: "Nagavarapu, Dileep Kumar" <dnagavar@amd.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Michal Simek <michal.simek@amd.com>, Conall
 O'Griofa <conall.ogriofa@amd.com>, linux-iio@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 git@amd.com, Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Subject: Re: [PATCH v5 14/16] iio: adc: xilinx-xadc: Split driver into core
 and platform files
Message-ID: <20261129000410.40db836b@jic23-hlaptop>
In-Reply-To: <awXDzR6tSPHh64SZ@ashevche-desk.local>
References: <20261110050201.1850399-1-dileepkumar.nagavarapu@amd.com>
	<20261110050201.1850399-15-dileepkumar.nagavarapu@amd.com>
	<avNGcpcemoeE3J7O@ashevche-desk.local>
	<42949fe9-b336-40e7-8a8e-43f6d24da9bc@amd.com>
	<awVzDqxuwsOjoFCi@ashevche-desk.local>
	<f7273b47-0835-4afb-9e45-ddf729f05b8e@amd.com>
	<awXDzR6tSPHh64SZ@ashevche-desk.local>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 24 Nov 2026 19:05:17 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Tue, Nov 24, 2026 at 10:23:29PM +0530, Nagavarapu, Dileep Kumar wrote:
> > On 11/24/2026 4:50 PM, Andy Shevchenko wrote:  
> > > On Tue, Nov 24, 2026 at 04:33:59PM +0530, Nagavarapu, Dileep Kumar wrote:  
> > > > On 11/10/2026 9:59 PM, Andy Shevchenko wrote:  
> > > > > On Tue, Nov 10, 2026 at 10:31:59AM +0530, Dileep Kumar Nagavarapu wrote:  
> 
> ...
> 
> > > > > > ---
> > > > > >    drivers/iio/adc/Kconfig                       |   8 +-
> > > > > >    drivers/iio/adc/Makefile                      |   5 +-
> > > > > >    drivers/iio/adc/xilinx-xadc-core.c            | 690 +--------------
> > > > > >    drivers/iio/adc/xilinx-xadc-events.c          |   1 +
> > > > > >    ...inx-xadc-core.c => xilinx-xadc-platform.c} | 818 +-----------------
> > > > > >    drivers/iio/adc/xilinx-xadc.h                 |  27 +
> > > > > >    6 files changed, 72 insertions(+), 1477 deletions(-)  
> > > > > 
> > > > > This is weird statistics... I think it's a bug in Git. What it did, it copies
> > > > > -core.c twice and uses statistics on each file after that without duplicating
> > > > > the *original* amount of lines.  
> > > > 
> > > > I generated the patches using the following command: "git format-patch \
> > > >     -M \
> > > >     -C10% \
> > > >     --histogram \
> > > >     --base=origin/togreg \
> > > >     --cover-letter \  
> > >   
> > > >     --subject-prefix="PATCH v5" \  
> > > 
> > > Hint: You can use -v5 instead of the above long parameter.
> > >   
> > > >     origin/togreg..HEAD"
> > > >   
> >   
> > > > If I remove the 10% similarity threshold from the command,  
> > > 
> > > 10% is way too low threshold!  
> > 
> > Is it OK to use `-M -C --histogram` (default thresholds) instead?  
> 
> Yes.
> 

No.  This makes it very difficult to see what is actually moving.

I found the result to be near unreviewable in patch form. I want to
see stuff disappear from one file and appear in another and -C destroys that.
So please don't use -C. 

Jonathan

> > With it, xilinx-xadc-platform.c is shown as a new file with all lines as
> > additions rather than as a copy of xilinx-xadc-core.c. The statistics
> > then look like this:
> > 
> >  drivers/iio/adc/Kconfig                |   8 +-
> >  drivers/iio/adc/Makefile               |   5 +-
> >  drivers/iio/adc/xilinx-xadc-core.c     | 688 +------------------------
> >  drivers/iio/adc/xilinx-xadc-events.c   |   1 +
> >  drivers/iio/adc/xilinx-xadc-platform.c | 677 ++++++++++++++++++++++++
> >  drivers/iio/adc/xilinx-xadc.h          |  28 +
> >  6 files changed, 733 insertions(+), 674 deletions(-)
> > 
> > Are these statistics OK?  
> 
> Yes.
> 
> > > > xilinx-xadc-platform.c is no longer detected as a copy of the original
> > > > xilinx-xadc-core.c, which is not the expected output.
> > > > Is there a better command or approach that would allow Git to recognize
> > > > xilinx-xadc-platform.c as being split from the original file while also
> > > > producing meaningful diff statistics?  
> > > 
> > > But it's not a full copy. Have you tried to apply the patch from the mailing
> > > list and see if `git am` correctly recognises the split?  
> > 
> > Yes. I applied the v5 series from the mailing list with `git am`
> > and all patches applied without errors  
> 
> So, then it seems like a Git bug as I pointed earlier, and hence it's fine
> to use 10% threshold in _this_ case.
> 


