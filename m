Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40698606AAC7
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 12:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cGwLeNX1;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=MJC90aRe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S8xxva4ThpC2oCA53EXJgyB2wQoeT9mq5ot1WPwLUys=; b=cGwLeNX1CT0AUCfYH5jC+INgui
	OUijdXJAevOl38aEvmRCOHbS4Bb7MMNtMkVweGsC8oEPSsfU9P3DtQsZhWfIFDAS0L4AxMlC+Oqf5
	rFKqX0mvftNF/XLiL4pXDAdHRfMgapwK/DRu+YRb6FXAviZRq3g9ByzoUSDBd4Bd0KsbTKuT2j4Nd
	Eqk+5+pzFXGGy9DB2hJ+ejIrKl4Ua3/o6bhhjce3oe9cc2M7i1j1ZbL9Os51aOt5pX/fNuwc5F9ST
	fT27SFg+mZuJlM7P+hyN/wthdXzqYdTnEz+aFJ1f+tVtlpCkf4zzn3PPz2NnWy9l9zeKsjxZ+1pLQ
	v3+6wVjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeX8I-00000002Q0C-3azN;
	Fri, 18 Dec 2026 12:32:22 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeX8B-00000002PzM-0o7v
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 12:32:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797597230;
	bh=S8xxva4ThpC2oCA53EXJgyB2wQoeT9mq5ot1WPwLUys=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=MJC90aResyDSuwTj9NWp7I1WMBxIv/SsgDkj0c5LJoKXKaZ6JdxSKTkbfBxB+mRe7
	 6IcBSWWAmtqc6OicfSWIf5KHmUHg0ml8hP7y4lrtDmyTKlEWcWx3RsVSPds29rtDv5
	 HlDcXHWVUSQ3U4u4FvFWBm2arV6gbRBN1MHr81iwJWRqPtJKM12/um9PekRJMXc0kX
	 rOJ4l9OG9xCkZfVPdDp6E7yTwnjOiW17ReD9qYIW533vxxttJ7k1wL1k/QehefYIfB
	 fXTvfAprIJr5ZEbyYQePrrAOLrY3h6I/yXWezcTFZQI34muisxuCjfdMX/wjcUpLLL
	 qUAbyfKRuejTg==
Date: Fri, 18 Dec 2026 20:31:25 +0800
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
	fugang.duan@cixtech.com, daniel.almeida@collabora.com,
	aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org,
	akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v6 5/5] arm64: dts: cix: Add GPU support for Sky1 Orion O6
Message-ID: <ayUnnesj7fqnn0G_@cix>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
 <20261218113245.3008548-6-cunyuan.liu@cixtech.com>
 <ayUf6gUYQ3f6jLoq@e142607>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayUf6gUYQ3f6jLoq@e142607>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_043216_701657_28536521 
X-CRM114-Status: GOOD (  11.20  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Liviu,

On 2026-12-18 11:58:34 +0000, Liviu Dudau wrote:
> On Fri, Dec 18, 2026 at 07:32:45PM +0800, Cunyuan Liu wrote:
> > Add the Sky1 Mali GPU node with its registers, interrupts, clocks,
> > external reset and GPU power domain.
> > 
> > Keep the node disabled in the SoC file and enable it on Orion O6.
> > 
> > Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
> 
> Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
> 
> Do you want me to include the patch if I push the rest of the series
> via drm-misc-next?
>

Yes, please include patch 5 and push the whole series via drm-misc-next.

Thanks a lot for reviewing the whole series.

Best regards,
Cunyuan

