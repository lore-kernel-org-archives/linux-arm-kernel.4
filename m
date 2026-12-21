Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D532B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 21:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gZoM0ZPR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redaril.me header.i=@redaril.me header.a=rsa-sha256 header.s=zmail header.b=mLnSXfwc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Rg9Se6Y3lkHleBgRA75nhaumjB8lsUKHzYzLqka2GXs=; b=gZoM0ZPRU0ejJm
	J3iJV5YMTFpXLOzXkFdLh11cNEobLmx/vDjDWUeNmi8Fw+FH1gbamcjarjBp6BdmdUVVgkYrWmGpG
	/DiO5mWn0sIdloTtEnPtoElU143Zpgn3jVOaPhj+xcLpfoDOlxn2RhLXzQrRR7nPu2bu3kMrbxJdU
	3Xex3FgkinWi6Fokjnj2R9z2q+KKDHgeYG9NEXmhvm00QtXfeHexLRFiHtA3UUMSVo8shBqnc0clI
	rbWENWHsDuN7Vdtxz3D5/SdPtqXRrDVUTJvDRMnz4KwRk2Ru//qcNOpxX/+/jfwAE1pZlXdYxOnfr
	mc6lNIblhaFqRZzqJGug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfl1D-00000009FNF-0Q8n;
	Mon, 21 Dec 2026 21:34:07 +0000
Received: from sender-op-o11.zoho.eu ([136.143.169.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfl1A-00000009FMs-2CXb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 21:34:05 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797888834; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=HdpGuTU+QpB9/b5T/AvNlwUsVfWPoZVSuh1KrcAKczCni3tmXLHBeCYq0Dz9OrY4yWoiyTWzV9KHSTn/ZuYI6CuUFh1lY6Uqd8wYAnCrG8YiPSYoLN+a6ezzKrBfTKHSn1n8dhlvkctflDkgGfHJynOYw3FcY9N/6tRJpnxeUpE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797888834; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Rg9Se6Y3lkHleBgRA75nhaumjB8lsUKHzYzLqka2GXs=; 
	b=e8TMtbj7aDbGm42QcNVxgFCPqMgI4277M/gDR4phM8BQzZuoW0jvmqsU2lsNM2gOIWCsa9Dp3vcMFjZgB/737eRXp7DPoUUIUMITwvxNL2Dczgz8HGx4QaUjx8VM13Z8EAKDz3TKQWotcvxFzGdGjZi7bWWhR90cmH1jd2AOU1U=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=redaril.me;
	spf=pass  smtp.mailfrom=fabio@redaril.me;
	dmarc=pass header.from=<fabio@redaril.me>
DKIM-Signature: a=rsa-sha256; b=mLnSXfwcMgJw6Rmy2ZexPH9ysUbCZG362E5CsKMdaD75br4VY0GB4bx4lUNANkTnAMvDzWRYnn2BkYP7joA9Y4kxK6JTa816ST28DJyfUTWqGstA5w7gjKLQ881A5JfvDjfHTB7IK+nH0Xac7hjDXhde8fg7kCOcbIkpgq+p7mo=; c=relaxed/relaxed; s=zmail; d=redaril.me; v=1; bh=Rg9Se6Y3lkHleBgRA75nhaumjB8lsUKHzYzLqka2GXs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797888831481140.87411709804996;
	Mon, 21 Dec 2026 22:33:51 +0100 (CET)
Message-ID: <25dcfe58-fca1-45aa-a304-197ae58b923d@redaril.me>
Date: Mon, 21 Dec 2026 22:33:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 13/18] iio: adc: s2mpg10-meter: add chip info structure
To: Jonathan Cameron <jic23@kernel.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Joshua Crofts <crofts@kernel.org>,
 Juan Yescas <jyescas@google.com>,
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Fabio Forni <development@redaril.me>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261217-s2mpg1x-odpm-v2-13-662d53412758@linaro.org>
 <20261220201758.2560acb6@jic23-hlaptop>
Content-Language: en-US
From: Fabio <fabio@redaril.me>
In-Reply-To: <20261220201758.2560acb6@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_133404_736641_737E8089 
X-CRM114-Status: UNSURE (   5.43  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 20/12/26 21:17, Jonathan Cameron wrote:

> https://lore.kernel.org/all/20261128-iio_rescale_platform_ids-v2-1-4c35f16c4f77@redaril.me/
> should proved helpful once it lands.
> 
> +CC Fabio.
> 

Thanks for mentioning me. I submitted v3, let's see how it goes.
https://lore.kernel.org/all/20261221-iio_rescale_platform_ids-v3-0-e4e6dc9f15b3@redaril.me/


