Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E626606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 22:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e3VC1aTx;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=seoypCyh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kqizKnkzXASxpDywdp4v0HBpo1LEiS0QuzeIZ+DVXM4=; b=e3VC1aTxSVfw1KJqHTau6Uvh/L
	QepTNr/kTeoorV+5lAjYhwjvjHnCB7JpB6cERyzolX/WpHZa6uSjbFs23Ly0Ma5WHiNz8VSgo41eP
	J4HdcnvZ1ofxGsfAI3JsBJkuaeU9gVTpVirapyabwYhurchtkYyWCH228aDq15Z/F1OthdM8HQ86Y
	Kn8IO9fLO15qBpqbR/+MSxYNiyNwHet6QW1BtcPHS4OLtMVMR2KLAPXlzu02FblTvIkAn8RMYa2Fq
	8PhrYxL7CvEvoTFif9r6/9QwFrl6ZcvJyK58n88AxhpyrWJZthdHnwAO6yhQ4LOWbowJxfrWe/4wi
	oTzGkA4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYW3C-00000009X4V-08Xw;
	Tue, 01 Dec 2026 22:10:14 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYW38-00000009X43-2loA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 22:10:12 +0000
Received: from killaraus.ideasonboard.com (p773008-ipoe.ipoe.ocn.ne.jp [153.242.130.7])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 95BD79A4;
	Tue,  1 Dec 2026 23:07:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796162849;
	bh=G0eG31jkgH5/lkatZC93Z7WNceg0Yii1NS4BfvQDY1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=seoypCyhzIAFOPdtsmNYGSnNkq2prjpQkby6uS2Zkn5ygK9PaGtOS7xZH117g5j9V
	 YmTvwqGFVJvobdDi2kOMMWpGDRoj4rxWB+6gyoKWB70LL3iZywR6OxGqR/sGQzeYzF
	 /e7nlPvdGMDfZwPDW8o72dN1btPAsXKrACzGqMuE=
Date: Wed, 2 Dec 2026 07:10:02 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Anthony McGivern <anthony.mcgivern@arm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, linux-media@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Nayden Kanchev <nayden.kanchev@arm.com>,
	Konstantin Babin <konstantin.babin@arm.com>,
	jacopo.mondi@ideasonboard.com, kieran.bingham@ideasonboard.com,
	dan.scally@ideasonboard.com,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 13/24] media: mali-c720: Add Mali-C720 ISP driver
Message-ID: <20261201221002.GA321099@killaraus.ideasonboard.com>
References: <20261124-b4-initial-upstream-candidate-v1-0-0cb9bde1bd30@arm.com>
 <20261124-b4-initial-upstream-candidate-v1-13-0cb9bde1bd30@arm.com>
 <179559694752.14607.4218343265884065337.b4-reply@b4>
 <1757ee89-1c08-49d6-9a85-e9b516c889df@arm.com>
 <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_141010_872796_26A4172B 
X-CRM114-Status: GOOD (  16.34  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 07:40:41PM +0100, Linus Walleij wrote:
> On Thu, Nov 26, 2026 at 4:54 PM Anthony McGivern wrote:
> 
> > Although the documentation mainly discusses hotpluggable devices,
> > our device is not hotpluggable, so this is primarily to handle
> > the case of an explicit unbind, for example via sysfs. This was
> > added for completeness, but I would welcome guidance on whether
> > supporting this case is necessary or whether we should simplify.
> 
> I think you could simply set .suppress_bind_attrs on the device driver
> to make the AI review tools stop complaining about this.
> It's probably best since unbinding is not intended.

I don't think that's a good idea. The next logical step would be to drop
support for unbinding of all platform devices to work around stupid
fuzzers and review bots. Unbinding is a useful feature during
development (and even in production in virtualization use cases).

-- 
Regards,

Laurent Pinchart

