Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F34606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 14:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XHLXsloI;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=L6+kavHR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IQ8L+Worpat08qV8TryiK4WzjGiDxg3b+jtb0Zsg/+0=; b=XHLXsloIHOYfRH
	Jgd9++WFqDMSkBX3azuuBeevJ4c+OyKjVGE97X86QvTg+1xk8al541zUhtQGMv5KqCFyq/LIIHjME
	WXq9na69uwJ+/T+nfakUCOzImh2v47wDWYyb6LI1Mj9+FLoXOaTQBUqAvsak62DoKiKohm27E+qwj
	vM4/qJ6Q/Q0wP07ZROxVRSCOgkWVjoRu3tOdFMF6KYjPVqgh5kSHpZS7LxBbtFkvQkEQrkDjeDbpR
	HHoT/ozNdXSvMRzTSrSiUciZucUGPTDpVjtry6hoH5dnMOyaeMlXn7lTPeafVu7SuB/SenTnszNUO
	Zx4PYYMQUaA/XVV6R87w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdToC-0000000At9q-2ChN;
	Tue, 15 Dec 2026 14:47:16 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTo9-0000000At7z-2RJI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 14:47:15 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 22E84143D;
	Tue, 15 Dec 2026 06:47:09 -0800 (PST)
Received: from [10.33.48.33] (GM14V85S.arm.com [10.33.48.33])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 644583F628;
	Tue, 15 Dec 2026 06:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797346031; bh=7ndnnSdHcAsE9jBK5jqUhBwfeqVIoyW9/BAYde/sYJQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=L6+kavHR8V388zsswTIxHEPH2ALYJksvnFw9XAm2LnlBTfkK97zClqX1g+BH+uV/C
	 xZ9Hkf8dakUyzbv+oF0vSWqdyD+jajSIW+vYqdU5Sun46nPbk+BzYmftLmDeCJss1g
	 9d/53paiWO1dlMsTjgNACBiFMt/MDdUQW4TTMMh4=
Message-ID: <2a4410e2-6530-427f-a7d3-1957e1a19a94@arm.com>
Date: Tue, 15 Dec 2026 14:47:06 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/23] media: uapi: Add 24-bit Bayer media bus formats
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Nayden Kanchev <nayden.kanchev@arm.com>,
 Konstantin Babin <konstantin.babin@arm.com>,
 Linus Walleij <linusw@kernel.org>, kieran.bingham@ideasonboard.com,
 laurent.pinchart@ideasonboard.com, dan.scally@ideasonboard.com,
 Sakari Ailus <sakari.ailus@linux.intel.com>, Rob Herring <robh@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 niklas soderlund <niklas.soderlund@ragnatech.se>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-1-b8bde344bd84@arm.com>
 <ayFJvaXll5Kt2D2r@zed>
Content-Language: en-GB
From: Anthony McGivern <anthony.mcgivern@arm.com>
In-Reply-To: <ayFJvaXll5Kt2D2r@zed>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_064713_794919_7ADCEE5E 
X-CRM114-Status: GOOD (  13.24  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jacopo

On 15/12/2026 14:09, Jacopo Mondi wrote:
> Hi Anthony
> 
> On Tue, Dec 15, 2026 at 01:26:09PM +0000, Anthony McGivern wrote:
>> From: Anthony McGivern <Anthony.McGivern@arm.com>
>>
>> The Mali-C720 ISP processes Bayer data on a 24-bit internal bus. Add
>> media bus format codes for all four Bayer orders and document their
>> data layout.
>>
>> Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
> 
> Could you check if these patches already posted from Niklas might help
> you ?

I took a look at these. It looks like our 24-bit Bayer media bus format
definitions are identical, so I'd be happy to drop this patch from our
series and add a dependency on Nicklas' series instead.

One interesting difference is that we also have some 20/24-bit Bayer
pixel formats internally for RAW capture and memory input.
However, our hardware packs these into 24-bit containers, whereas
Nicklas' series defines them using 32-bit containers.

This isn't particularly relevant to the current series, but we will
eventually need to define equivalent formats using 24-bit containers.

Thanks,
Anthony


