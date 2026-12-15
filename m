Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B269C606A687
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sFZfbYuU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9wVMvIJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V3nwOqIUfAXNWirtZhJa1dQ9E7mh87hVJEYiS/HbQCA=; b=sFZfbYuUTeQVm/Yx5INrxNLO+x
	Dk1T+ab/AB4+svJjU/+4e50m9LRMgK31sT4oi46H/6gMsK8aiQoNXzj2vwqAxQYskkh6YUh9t1iYK
	QzyyWKhTniBM7OqmlepBUdzhz6rxsl4BuM8oQXox3qtpqTm2nBVR0OzBkPVGpKqsLOCJ5SHZ7EylI
	kH/OASbiFaOHo2TztimrCJ7KngkAMFCYTzLei8Fjuo8HVtjyGMhtd+jCQI7VNzJpqnh9eiz0Sobr6
	CGdikdc6zT3+DRIn6YtdqISwlrhHM7RdUnxflLH6xJDl5sOUreAil8yIlPRkGQeJOxZStuE0Nqovc
	WdHLCpGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOhV-0000000A1xf-1u8a;
	Tue, 15 Dec 2026 09:20:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOhT-0000000A1xH-48jg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:20:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5DFD34054A;
	Tue, 15 Dec 2026 09:19:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C241D1F00936;
	Tue, 15 Dec 2026 09:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326399;
	bh=V3nwOqIUfAXNWirtZhJa1dQ9E7mh87hVJEYiS/HbQCA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l9wVMvIJgQfZ3VB1/6ZrINRNLj9XkDvR3vHuQ57CHAqnoRAOlodacr09sbwd87OeX
	 so0D2QEP83klTdnTbZPVL0fXEGh/KjjQngriGUJ52yKDk3b7aRa8YhxX8hnjV7dUwW
	 AC+W3LDWwRpqTQobGSBRyyCQTn4tZiYdtSr4iNdLLUIXx8PDPLOqdkoCBHK7SP5erK
	 O4iYZeaVxBrNaRXLEQ/4wu4PpgyGloaweCq+971tClD3Q2Ugb1P0ysq/dSD6G1Z0W6
	 OJj5VYI1oCId7QWPsbCvSTPsTFZEUUs7auLU3D3Yw7nWSoSUU/SZUCmG7SVyW3655x
	 M5PW/58zBGMCg==
Date: Tue, 15 Dec 2026 09:19:54 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Adam Young <admiyo@amperemail.onmicrosoft.com>
Cc: Adam Young <admiyo@os.amperecomputing.com>,
	Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>, Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org, Andi Shyti <andi.shyti@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Huisong Li <lihuisong@huawei.com>,
	MyungJoo Ham <myungjoo.ham@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3] mailbox/pcc.c: ignore errors on type 4 channels.
Message-ID: <20261215-hopping-fearless-impala-2f5d74@sudeepholla>
References: <20261214160709.1203742-1-admiyo@os.amperecomputing.com>
 <20261214-ingenious-sparrow-of-energy-ec57b2@sudeepholla>
 <c090aded-dd48-4a29-888a-e0ce6c2d3ea9@amperemail.onmicrosoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c090aded-dd48-4a29-888a-e0ce6c2d3ea9@amperemail.onmicrosoft.com>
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
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 03:08:18PM -0500, Adam Young wrote:
> 
> On 12/14/26 12:59, Sudeep Holla wrote:
> > Hi Adam,
> > 
> > Please follow patch submission process.
> > 
> > 1. Where can I find v1 and v2 as this is marked v3 ? It is better to
> >     point to last 3-4 versions atleast if vN becomes too big to list all
> >     N-1 versions.
> 
> Will do.  However, the change is identical to previous versions. I did not
> understand the reason for not accepting it before.   I appreciate this
> feedback, as I now know what I need to clean up.
> 

If there are no changes between versions, you can mention that. I can't go
dig for v1 and v2 without the references. I don't remember seeing it, sorry.

> > 2. Most of the submissions have followed "mailbox: pcc: ...."
> >     Yours seem to change that pattern, not a must but good to have.
> 
> I had  not noticed that.  I will correct in V4
> 

Simple git log on the files you are touching will tell you lot on how
the commit messages are written and what is the maintainers general
expectation in that regards.

> > You have been posting patches for a while now and you must take care of
> > some of these basic things by default by now and not expect to be pointed
> > out by the maintainers/reviewers.
> 
> Heh.  Obvious to you, not so obvious to someone new to this. Thanks for
> being explicit.
> 

No, such simple things are not rocket science. As I mentioned, just a brief
look at the history of the files you are touch gives you lot of such info
and I repeat you have been posting patches on this mailbox and PCC for quite
a while now. So, you must also follow other changes in that area more carefully
and understand some of the basic expectations. I have pointed some of these
in the past as well. That is one of the reason you patches may get ignored
as you ignore the comments given to you.

> > 
> > On Mon, Dec 14, 2026 at 11:07:09AM -0500, Adam Young wrote:
> > > THE ACPI spec states:
> > > 
> > > "[The Error status register] Contains the processor relative address,
> > > represented in Generic Address Structure (GAS) format, of the Error status
> > > register. This field is ignored by the OSPM on slave channels"
> > > 
> > > Referring to type 4 channels.
> > > 
> > > https://uefi.org/htmlspecs/ACPI_Spec_6_4_html/14_Platform_Communications_Channel/Platform_Comm_Channel.html#hw-registers-based-communications-subspace-structure-type-5
> > > 
> > Can you just refer the section by name as this seems too big and the link
> > is truncated. It is wrong as well as it is pointing to type 5 which is not
> > supported yet by the driver.
> 
> > 
> > You can add what change does, you just seem to state what specification is
> > saying but not what this change does.
> It is summed up in the title of the patch:  "Ignore errors on type 4
> channels."  I can try to make it more explicit.

Not just try, please be more explicit as why you need to ignore. Is it
causing any issue on you platform or are just being cautious and aligning
to the spec. All those info helps the reviewer and future readers of this
change.

-- 
Regards,
Sudeep

