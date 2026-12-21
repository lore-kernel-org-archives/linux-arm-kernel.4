Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C26D7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 04:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iieg6NmQ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wuQ/ehjV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=; b=iieg6NmQsBZ/u3kyTUkh6d0Hsb
	LKIT+MtiKqV5s4tL22ENwI+Qz2jSiDnW7rlMFaaHF0yUGtFSJdcmYmwWJWGTWydm0N3qKDhdcQxcu
	cZ0gkn+E6gy7a5zi+5erzu8ohHIKDTImWQis3ORvKj8mBK8YFcAb+cqPNW8RIWwfvdNdzD0K/8c7b
	kh3VCmlZp1vZ+FSOjBoqwiaFAaEJfbq125okvphfEHkQnzls0ZqaOe+CxFESX+zglh7GmaOphTful
	G8ki40L7GEAtMcltWugSju8tzYYzbad/6eGGKXG4kmfbLyG77OWC7ZXdfW5cbJ51Kzxxf9qKc/OUn
	TzQWev7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVQj-00000007B7F-2aH7;
	Mon, 21 Dec 2026 04:55:25 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVQg-00000007B6X-05Ki
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 04:55:23 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38abd922fc3so873186eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 20:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797828921; x=1798433721; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
        b=wuQ/ehjVTO67UdgEFbGodsWxSskLMmp39dz4w4b//o920r67bZPXDx5+yxyd+4xRMh
         n88ijL8dY4G1rshCqRGXGvhEwYVMyyhnmZFb2IJ9xI7yo3q4K0U9NciN+TcM1MWV0+uu
         8sgE/YbUvZ4f2q2ti7+ClYWSxf4qio97dPG+JUlbmu+XTxc9EJe10pjVjgm+JjyqEskk
         yDgpjgG2dOIxEcRCnDPc7g3JM3TuKnpBKungoMqu1TGqRu6PR4OZvubosgwU/oYj0n2h
         JslNXg9U7ygLSLpclTUftF/a5CCe4rZc6mYbqTr7NwxyVSWa+gS2fBKcivZT86jYFi2s
         FR7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828921; x=1798433721;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
        b=NnEMncm3JLvJ2VsY7VUl61A3AVGYUnTmqf8nZwoYuuayj4qg+OTeB88PxRhE4o5yHS
         vlCPbO7XDcmKIETNY4/P74m14Pz5crDWtXyZ+SKUpOUIYJBt3g5hqCwgWLQGprhW9hg2
         L3YRm1XglMt5G2vWSkL8f7HiDLSQgxTfpm6ZQDQloKo+R5zolZ1ewuFuSZACXOIP38tq
         yqHajkERgtcGXkU3qxllsBE5iiKEiyy+A4BwJTpajz5Q3/aYVtpKFM0gRt57yRZ+UkiR
         gT1O4aIcx6q/6NwUSQVu8VxZe/+Gfo+9F4q+CkEnyz/a99eGEiIeR9Rah4GKHKSNQz/P
         QqRg==
X-Forwarded-Encrypted: i=1; AL+hErGHQdbE3H/ZC+dK51VKZODGABiU1SJ/bAhhWVa1q1EFnJg+i/txArarb/dTw9ewenhzukR/UcrkVayYpMf0piVm@lists.infradead.org
X-Gm-Message-State: AB4q+uFwgeq8sZ2xZhu4maX4WeRDX0AapXKJQfkwQi5/P6zWna4aZ2Jm
	Z+wRbATe1MNa8ugmGAbNe943d/AFDi/RgeJrCd5XH3p3c89i8bqxpYcs5csBsR1zkdQ=
X-Gm-Gg: AZFdTZcD3rA8iLbh0kMb4ENbYqpkoKO2SfFNA1qSE1u+fW0PGE2hUQx6vvArcGSZRES
	DR3XxpeNaiFvL+hCYaYNfNSZyK+HN+YMcSUr55oC0bLH4uLQKftDnrAbd//fXjtiMssPMcTzKhJ
	vw4fe8k2IVt7oZiX7ZKmfOX/M6sbtFB1oJy1wFXF+syhjsJ+vPHYXaeki9MeWxbuUkbTNcgA2Sz
	gd81PB7KO3fnJGr/JvU4tkyU6hdO8nSP0g7VR8T1sXq0JBhXz1ngqq88xK0ZRyoIRyM46M09VaO
	mVKdcmXFDfwb9B3Wk4uCsYvXVfkvlQleKAWsXXH5HkyZsGbLeiDo0ejYyh5qXXWtt2WcUygNUyt
	ylEQSFn+a1cpFr5miBEzr4pOuLlhXROGUSJUjD7mPGGOZInjnn6ZO5KTVKmOKf7+IgsXe5g5Ohf
	i2cVb6XwGpD4PcVrL5Fi68CsVEjLmAR2/XQxxqEHFmrkG2NSOljj/UXT72Gfzt+drsbsntIt5eX
	Cvaz2T9rdKYwgu5HP/zQOQ9rX+w1cF1zsY0eR/kkU9wjtu1bc1wtymbkdwhZklHZ8OST7eaMPRD
	lBCKKd4O8/P0J5Tp+b0U4Lfc2sPl9O8UYokd6BbKjYfwd8rjk2U=
X-Received: by 2002:a05:7301:2f86:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38a99f970e0mr7521437eec.3.1797828920747;
        Sun, 20 Dec 2026 20:55:20 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm20107016eec.23.2026.12.20.20.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:55:20 -0800 (PST)
Date: Mon, 21 Dec 2026 10:25:17 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Venkat Yadlapati <venkat.yadlapati@yahoo.com>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	linux-mediatek@lists.infradead.org,
	Hector Yuan <hector.yuan@mediatek.com>, linux-pm@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v2] dt-bindings: cpufreq: mediatek-hw: Add MT6983
Message-ID: <ayixNQ-I4h046gQ9@vireshk-B250M-D3H>
References: <20261213-aries-cpufreq-v2-1-f4e95be54491@yahoo.com>
 <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_205522_098989_EF87685B 
X-CRM114-Status: GOOD (  18.46  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18-12-26, 09:43, Krzysztof Kozlowski wrote:
> 
> On Sun, 13 Dec 2026 22:20:37 +0530, Venkat Yadlapati wrote:
> > The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
> > Cortex-A710 and Cortex-X2, each with its own frequency domain and its
> > own register range in the CPUFREQ hardware.
> > 
> > Add a compatible for it, with the generic one as fallback, and allow it
> > three register ranges. The other SoCs keep at most two.
> > 
> > Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > ---
> > I used an LLM-based coding assistant to help write and split this
> > patch. I reviewed every change and tested it on the OnePlus Pad.
> > ---
> > Changes in v2:
> > - Add a mediatek,mt6983-cpufreq-hw compatible with the generic fallback,
> >   and allow the third performance domain for it only, instead of for all
> >   SoCs (Sashiko, Zhongqiu).
> > - Link to v1: https://patch.msgid.link/20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com
> > ---
> >  .../bindings/cpufreq/cpufreq-mediatek-hw.yaml      | 23 ++++++++++++++++++++--
> >  1 file changed, 21 insertions(+), 2 deletions(-)
> > [...]
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Applied. Thanks.
 

-- 
viresh

