Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013F4606A689
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tSkU+0vN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPY4eVq4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I8sGbCBs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wdQhpQTMO/7Aoz+b9WL+i5PnFf2LY7F5vWmLJqY+ZFY=; b=tSkU+0vNhT+uB4
	Vo1CZj5dE7WbimKKErAlaii7tWp2p8FDOws9UGpnDPt3JpQQTYw/aJFO8Tgwy6R+RqIhT0GSuXaxZ
	GEnJl6BEVQOvQSlbdVw8kSOFjIOGXj8mulEAd34hwqAangAotd985gRHAGLuiXWNda5n16f50fD2J
	nOULWf87s3KF3Uta1MMcX9JYd/95o3586UhkEEq6Hz7/icFHO44GZqGb7dLomlFBX1qGYP9F5JoL/
	+HhBzEgcpJUBd4O5EF1Av1SreywP7sNxLt3KHT5DkRrhkPwWMNUlomAHAwWkebuGicBEAmyKjCRXX
	Cbm14g7mi5tznhhKzysA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbidH-0000000GGiq-2mc0;
	Thu, 10 Dec 2026 18:12:44 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbidE-0000000GGi5-4Ayj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:12:42 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUeGi2509808
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:12:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wdQhpQTMO/7Aoz+b9WL+i5PnFf2LY7F5vWmLJqY+ZFY=; b=VPY4eVq4flyu1WU5
	mjO2b7e3pylz2XBNloQFCIpbFf5BUJI4qF6xaX1a6NDXNo6K7xJ/kAmx0ibkbPtp
	aDk2zKGRNyinKknB415cmM7279+b5iHzBbNcPJMm58nf1n110BW8lE2BfV62ScYn
	EU46FqeRAlBHfNoyECMWVQXf9A1OLUuAkdYbgygaJrAbZ+N4f83C5PytHaCF7ZLf
	SVaMMJE2FToHgH+H0MO0wAQ+aPIsMD5hM3N8OmpjQTEHBdo0BJnO1cNd5OWcCEer
	3GHoDF/Mho0zeplYbmtfvXH/XCp3nFH90aa2yq6lsWELpv1knTtf98qAujOdJsVO
	XVtUEA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1ehj3k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:12:39 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so18508eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796926359; x=1797531159; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wdQhpQTMO/7Aoz+b9WL+i5PnFf2LY7F5vWmLJqY+ZFY=;
        b=I8sGbCBsMP+8Cba1EQ7qiYXNjI1wO27D1QowVj+uekWUQPIXfX+9mSNsQOOPqSHEcz
         EORarXxNIN6oKSCyrfcyCvd0Exy3INtYs09BepbIMaOcsyGnkEIDtZoYWkIgeJDTv9y2
         Rb/dXM1ChJy6lt42Qyp/aVn7/nVBV3Yh7aXKOMU9oHxKTt9Z0hgZN0MShgVwQNh4fF0p
         QY7kEh5z1aC3gclgVlelx2k7HgMT7e3OOvPdshgfts9Z+w2P9fd7BSMT3zIcDrFWe0hc
         FPnzK3e6ETdI1T3eOpLB0Bfj47oCmEy37A/YWKLeTDaP0UKN0/NHmxXOHzXBFM4tdEVo
         n82A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926359; x=1797531159;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wdQhpQTMO/7Aoz+b9WL+i5PnFf2LY7F5vWmLJqY+ZFY=;
        b=JLANiaRyohwnc2i0SatNH/1gO30lF0VoWdrbtWiAi8iM2thjZq5KBpm35NYS/VOxmJ
         qbccB7oKLNRXJdZOqeePLznJ9evZLrq/QC/hhxGlYNq7wHVPsQnY+71+oNNxYW6xRdjm
         62tUKC0LbRpL+9iqkR2OOlGY+QHGQ2iKcg7IgVhldIwMARYaPrYTsIjUmbA+OZ/T+x4a
         B/nH9gamopEim8q5OnkTjKZ+sryuqwIzvh2aC9hOHP3wgkD3Su/4hpTc4si0HFsfH8En
         naCd+UAI+ivPiMoaHSaVcCQd2X8r73crewVHOzJviYTlNeiZgXzVKBAWn9zLiQpD51gW
         IwmQ==
X-Forwarded-Encrypted: i=1; AL+hErEww8f+CvepI+M+fYN/wyKeTEWrgVvcUheIp43eR44d+zsZ8Bl59cVhalG2PPkr1SEWvZpaQBtNeUiAP2lBfaeI@lists.infradead.org
X-Gm-Message-State: AB4q+uEIvkooIV5JTqU9mlhH3JNoP6iLEAQDZOfkddPPIrwl8mM7T8JO
	386pwTV+NCTzQA4y28X1k0K2ClOWPgjMzX+1DnBlWMRfpGSjb1LB/Inr8wegtM5v6Asvlaya097
	KYzPElm1KHSpMFzDanJfkGvHmM6RZy5XUKaWEvlfxkXS9yGJewzz/Fj5BubLBQmUxII35Msj71B
	gguw==
X-Gm-Gg: AZFdTZeonoB4dOd6XV1tJsdgzDH/nmhOC/Rdav1dP9BOgK81d+z3B1jTAsgHORrkbat
	ujA4RGl9PJRFeCcPCS8CuWbDshwHXBnK8zJs31EyWW4XutjABY9oXtqtYOts7jdm68mx4onmzYI
	WgyaesOddeaRfWGV8CaZ02cmy7EzK9aOzYbInxmy4/2E8oLSY/9On7H7NVYfg4cuftXmnMzGgzS
	XH/4A+w9aQP5fl5MX5w63JbeIycv0Sj/Qvk/d/72da2+TqurMJoxK4zy8Qh6wBvp1iqfiiP4RhF
	MwSxS5WooNr5Ki1tP5zLeBoDEi9u1QOsI+4ehgUvizYB6qUNPvYymy3QM3xpKY1n+8Oamfo/vrQ
	9w095bvZl0rsq94G8oCjhKwNWUX0TX9oZ+/QTivM7N3XUBZB7S9pqNvWHOfuCV53pw9izAHrvPA
	==
X-Received: by 2002:a05:693c:88c8:20b0:382:61d0:f375 with SMTP id 5a478bee46e88-389bc4fc8f0mr6774925eec.7.1796926358634;
        Thu, 10 Dec 2026 10:12:38 -0800 (PST)
X-Received: by 2002:a05:693c:88c8:20b0:382:61d0:f375 with SMTP id 5a478bee46e88-389bc4fc8f0mr6774891eec.7.1796926358070;
        Thu, 10 Dec 2026 10:12:38 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm21717460eec.21.2026.12.10.10.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:12:37 -0800 (PST)
Date: Thu, 10 Dec 2026 10:12:34 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Linus
 Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Jacky Huang <ychuang3@nuvoton.com>,
        Shan-Chun Hung
 <schung@nuvoton.com>
Subject: Re: [PATCH v3 2/4] gpio: shared: Replace open coded
 fwnode_is_gpiochip()
Message-ID: <20261210101234.00001c30@oss.qualcomm.com>
In-Reply-To: <20261210093024.842770-3-andriy.shevchenko@linux.intel.com>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
	<20261210093024.842770-3-andriy.shevchenko@linux.intel.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1aeb97 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=QyXUC8HyAAAA:8 a=HnYu5jUqzvObn8AZXWAA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MiBTYWx0ZWRfXw2zfpsqPuqLs
 7wj+l5FPErjO8PCYdFyOs3p8+z1ekwXLDECrOSFs4bZPO5r7x8J3Ogi3zwsnbz5fUMzMqpXpCAb
 yd7hXghwyK/iVhxgEMhJEp8yr/uTV/Y=
X-Proofpoint-ORIG-GUID: Ph-TVLkyOYGygVtZWBAaSSxzoiSbov3_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MiBTYWx0ZWRfXw2UEjaT2SKo1
 tZYYYuh21uKxsZCb8UBlwq6s47BJkkUJMbyeK4ZK/ls/rXtD2ifALxAzwXWKOIJXLklm8Zg5KAq
 RtUFiHA8bw7jwv5tJIcH04i7W7TWEiCqcidguwqYW8IC7E0Z2s1EoMCj8fqWTOePz7xMlMQ4VP0
 bSXNU012A6umEHO/zNcpC+U9LGeoBoUyrK7ZKodIID83ZBz8aAceSteEu4aorKJn6Aa8+89fsg7
 MMpxag4RqUUZc+1X6BrKDhOHURutNkq6+50hfFuOAtIqRFduRJuNlGf+Vk4s1f1Es7PmREQiR1P
 AYlZjGVzjN/XutcnT98ZTHhXbytPKG15ZXVYUBnFn4EYiBWCjrLzETnaGmhz7skqs7YuscaIdCa
 lmOEOmMzcZzd/5mxrci7sPC8JSTAm3lUV1f9/UbS5jxTlJhUJNq75Hz6sZYWuzLjRv0zuYZFp/s
 g/ltYaNcqWPgPUMRxvQ==
X-Proofpoint-GUID: Ph-TVLkyOYGygVtZWBAaSSxzoiSbov3_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100072
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_101241_152536_C2D17585 
X-CRM114-Status: GOOD (  22.30  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 10:06:09 +0100
Andy Shevchenko <andriy.shevchenko@linux.intel.com> wrote:

> Since GPIOLIB provides a helper, no need to open code it, hence
> replace that piece by fwnode_is_gpiochip().
> 
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Hi Andy,

Quick drive by.

> ---
>  drivers/gpio/gpiolib-shared.c | 9 +++------
>  1 file changed, 3 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
> index 7625f0ba1683..2d61cf21ab52 100644
> --- a/drivers/gpio/gpiolib-shared.c
> +++ b/drivers/gpio/gpiolib-shared.c
> @@ -153,7 +153,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
>  {
>  	struct gpio_shared_entry *entry;
>  	size_t con_id_len, suffix_len;
> -	struct fwnode_handle *fwnode;
>  	struct of_phandle_args args;
>  	struct gpio_shared_ref *ref;
>  	struct property *prop;
> @@ -187,7 +186,7 @@ static int gpio_shared_of_traverse(struct device_node *curr)
>  			continue;
>  
>  		for (i = 0; i < count; i++) {
> -			struct device_node *np __free(device_node) = NULL;
> +			struct fwnode_handle __free(fwnode_handle) *fwnode = NULL;

Whilst you are here, any chance of fixing this up to match
the guidance in cleanup.h to declare constructor and destructor next to each other.

>  			char *con_id __free(kfree) = NULL;

This one is fiddlier to tidy up as not always set.

>  			struct fwnode_handle *curr_fwnode;
>  
> @@ -197,9 +196,8 @@ static int gpio_shared_of_traverse(struct device_node *curr)
>  			if (ret)
>  				continue;
>  
> -			np = args.np;
> -
> -			if (!of_property_present(np, "gpio-controller"))

			struct fwnode_handle __free(fwnode_handle) *fwnode = 
				of_fwnode_handle(args.np);


> +			fwnode = of_fwnode_handle(args.np);
> +			if (!fwnode_is_gpiochip(fwnode))
>  				continue;
>  
>  			/*
> @@ -216,7 +214,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
>  			if (args.args_count != 2)
>  				continue;
>  
> -			fwnode = of_fwnode_handle(args.np);
>  			offset = args.args[0];
>  
>  			entry = gpio_shared_find_entry(fwnode, offset);


