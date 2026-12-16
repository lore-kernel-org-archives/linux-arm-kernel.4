Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F757606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T/Roz5sQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TCg+Wo6m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Subject:Cc:To:From:Date:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=; b=T/Roz5sQDpdleL5Uc7xMWYWnW9
	it4/d4SIkTALojF0Pir5nBsik5GLb770w9aRary87Cejyp97w5FxqiX80YPLMYRWQRE3beRgYP1f6
	qFf3wTpqa2PNZNScpzTh+sSytaZeB1+qZuRq/Vs1Wd+aTt3fw5c9DrH0vlu87ylJthUUMiqrCRLBf
	qjaj4I2+wnKuvYukaCuW2LnLaYR5kIH943HKtVLlI07AykTGHiOGxczkZPWgbulLywpKiH87n95dj
	5+o8EUtE0lBR2Kz4JEkdIJIM8KL5vT6toxOcg/3XajXk2PgQlYwqIAoEelO6Rp/5KSTBLBqDTQMga
	rcFwWRRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdovP-0000000DqDE-0pUG;
	Wed, 16 Dec 2026 13:20:07 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdovJ-0000000DqAA-1dMj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:20:04 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso131155e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797427199; x=1798031999; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=;
        b=TCg+Wo6mk0a1w3ey68N0gSil4l7Bd/wxkW23Nb99ISjooYyqlihcDaEgzG93+GKpWK
         GasvJ44JNUqTJ4i5UEVed80zNKb97clVSuAZTocv0u9sAg8EhJGjID+lw1MPtadU69PG
         62IEqQUbRVI5/xiyaEMVMk4BDhyMak9rwielADVTVe8XIgL/Sp+k3QuQWj1Jwd+C/OTx
         kENNgqrlzD79iDeg8yTh5QdkRmuzRcyRDkrCckq4FkB0zpZqBYHh9jJWtpexZzDIhvQ/
         csn2n2CfbJw3coo9MXgP5OB0Z5aB6ZhWjZHg3LGm/Vsf0uMc6OCsnlgI0XrYGwfMk5K2
         RzDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427199; x=1798031999;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=;
        b=Cq0fQGPyGqw24RAHGoiaNFeJGBpRX0zqdyzm1OuAw5OgYaPCTrZKV7fJoRS5Hcjf9e
         1uEPhMWjWTSo9LLEcKlZ+pUxDRUU4XYGT4g6PWHSZhXHB73TJz7aYa0kaqf0LudqTwr8
         LoVSnJcXzG59Kn21ptHEOtXobKiSIa/tFLtXBdhBIKHfhCacfywHoKWy3sJmWfLIKDJu
         dAyCvo28tVCLPFHB49F+2UkGApacuaNYmF63H/FlpQjbM4FVkkM9Q7CtCJT98CmT1wJz
         tC6FhafZPjr2RVPw6Gy9ifWN3txJwezqAqpGlBJ0Th6RfO8n45ZcSzT03k8v1RXkDRW2
         0jFg==
X-Forwarded-Encrypted: i=1; AL+hErHE9Z8VX0GQlBqEInaHLkh4Fn9g/CsiGa+3fUOx+51PpLPdy5pO4gvjfySiW8vWMpY034DSmRetumHeACCN771R@lists.infradead.org
X-Gm-Message-State: AB4q+uHUCMe9Tj3+JwUEFc8FTnwBNnoeFEr15YEmLVQlvOrND/imNfFa
	/rDznQCFvgY1OIBB/QYme0pIT7hNbrKolOR2OBGlb6luAVPAaB39/T6o
X-Gm-Gg: AZFdTZfvuMDgYjkTWTItIQe8drsCFhd1OOfPSQR89+m90wY27Gfi16loh+I353oJ7qo
	GU/UIpU4kAwHPHqkl8Lr36HixcsZmry7MhXudYtLk2OHXc6TMkgadRFHtQ9Fj24q5idhhWy4vgZ
	baOeSPk4hDbDYdZ5nmEL1xx049J99xjB+JJfLE/4wrbY9RDdEzwA6aRvE4n7Dyy8Zt6RZujw44H
	B2PC/NZlluEcbUdhIPdnT3Wam/ejVHPTr0aJBoV0iHrCCDaMZ7PreH0W4DWjIIgVU6ltXzYLKoC
	my26xn8zuxeV+VUMYh5UfW1bPsWT94U94lE7lNCTcs4XelBVjQJG1irF1h2QWn5v2ODiikCZJMD
	nuOYGVTop6heRPfvkHjlZW5l4tFcZrlrdWanbP2TQygikqyHKBZgWYFwmBH2QrOIrYOcw4BEO0T
	jMqUx18xRUgxFh9Cn4SNrfCqcg5TFiILXgAboaul2a6zmo6gdtXCKhByffYmyuWq/3lBMly4I1K
	FXWLB3Gp9ourO+qzu+LIxTkQtETMvgmkq7CFf1KDpOLE2pL48YxCkJFyW3LoFIqIi8mTGQ4y7yr
	w3CdMHlK4U1bSCAnzkswegFO4YVdw5fZJhs7MMu30qrTkrLmayLYGRqpkZ7kIm/uYAr6t7cqT8B
	zbDHYxCQnTP++n1AQy0BB1HN9ordvPzUmD97lRw==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bd93a181b0mr41499835e9.11.1797427199062;
        Wed, 16 Dec 2026 05:19:59 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm56363635e9.2.2026.12.16.05.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:19:58 -0800 (PST)
Message-ID: <6b228ffe.8311a98b.14f5e6.9dff@mx.google.com>
X-Google-Original-Message-ID: <ayKP-pgG6rbisa6n@Ansuel-XPS.>
Date: Wed, 16 Dec 2026 14:19:54 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v2 2/2] net: airoha: npu: attach passive devfreq
 scaling
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
 <20261216063717.1771359-3-ansuelsmth@gmail.com>
 <ayKO32b5kfNxaWAM@lore-desk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayKO32b5kfNxaWAM@lore-desk>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_052001_458917_67096F74 
X-CRM114-Status: GOOD (  30.12  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 02:15:11PM +0100, Lorenzo Bianconi wrote:
> > The NPU can scale to different operating state from idle to normal to
> > turbo. Attach a passive devfreq that will scale the NPU frequency with the
> > CPU with the use of OPP table and opp-required properties.
> > 
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > ---
> >  drivers/net/ethernet/airoha/airoha_npu.c  | 60 ++++++++++++++++++++++-
> >  include/linux/soc/airoha/airoha_offload.h |  3 ++
> >  2 files changed, 62 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
> > index 4d3195eb00f7..107b2ed61273 100644
> > --- a/drivers/net/ethernet/airoha/airoha_npu.c
> > +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> > @@ -12,6 +12,8 @@
> >  #include <linux/of_platform.h>
> >  #include <linux/of_reserved_mem.h>
> >  #include <linux/regmap.h>
> > +#include <linux/pm_opp.h>
> > +#include <linux/clk.h>
> >  
> >  #include "airoha_eth.h"
> >  
> > @@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)
> >  }
> >  EXPORT_SYMBOL_GPL(airoha_npu_put);
> >  
> > +static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	*freq = clk_get_rate(npu->clk);
> > +
> > +	return 0;
> > +}
> > +
> > +static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
> > +				     u32 flags)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	return clk_set_rate(npu->clk, *freq);
> > +}
> > +
> > +static int airoha_npu_devfreq_get_dev_status(struct device *dev,
> > +					     struct devfreq_dev_status *stat)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	stat->busy_time = 0;
> > +	stat->total_time = 0;
> > +	stat->current_frequency = clk_get_rate(npu->clk);
> > +
> > +	return 0;
> > +}
> > +
> > +static struct devfreq_dev_profile airoha_npu_devfreq_profile = {
> > +	.target = airoha_npu_devfreq_target,
> > +	.get_dev_status = airoha_npu_devfreq_get_dev_status,
> > +	.get_cur_freq = airoha_npu_devfreq_get_cur_freq
> > +};
> > +
> > +static int airoha_npu_devfreq_probe(struct device *dev)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +	struct devfreq *devfreq;
> > +	int ret;
> > +
> > +	npu->clk = devm_clk_get_optional_enabled(dev, NULL);
> > +	if (IS_ERR(npu->clk))
> > +		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n");
> > +
> > +	ret = devm_pm_opp_of_add_table(dev);
> 
> I guess this change is not backward compatible since the device probe will fail
> if the OPP table is not defined, right?
>

Yes you are right... The idea is that if clock is there then OPP should be
also there. Maybe I can update the DT patch and make it a required
property?

But still I think code should account this right? So -ENODEV should be
ignored and return early... 
 
> 
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
> > +
> > +	npu->gov_data.parent_type = CPUFREQ_PARENT_DEV;
> > +	devfreq = devm_devfreq_add_device(dev, &airoha_npu_devfreq_profile,
> > +					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
> > +
> > +	return PTR_ERR_OR_ZERO(devfreq);
> > +}
> > +
> >  static const struct airoha_npu_soc_data en7581_npu_soc_data = {
> >  	.fw_rv32 = {
> >  		.name = NPU_EN7581_FIRMWARE_RV32,
> > @@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
> >  
> >  	platform_set_drvdata(pdev, npu);
> >  
> > -	return 0;
> > +	return airoha_npu_devfreq_probe(dev);
> >  }
> >  
> >  static struct platform_driver airoha_npu_driver = {
> > diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/soc/airoha/airoha_offload.h
> > index 7589fccfeef6..ac776dc31487 100644
> > --- a/include/linux/soc/airoha/airoha_offload.h
> > +++ b/include/linux/soc/airoha/airoha_offload.h
> > @@ -6,6 +6,7 @@
> >  #ifndef AIROHA_OFFLOAD_H
> >  #define AIROHA_OFFLOAD_H
> >  
> > +#include <linux/devfreq.h>
> >  #include <linux/skbuff.h>
> >  #include <linux/spinlock.h>
> >  #include <linux/workqueue.h>
> > @@ -167,6 +168,8 @@ struct airoha_npu {
> >  #if (IS_BUILTIN(CONFIG_NET_AIROHA_NPU) || IS_MODULE(CONFIG_NET_AIROHA_NPU))
> >  	struct device *dev;
> >  	struct regmap *regmap;
> > +	struct clk *clk;
> > +	struct devfreq_passive_data gov_data;
> >  
> >  	struct airoha_npu_core {
> >  		struct airoha_npu *npu;
> > -- 
> > 2.55.0
> > 



-- 
	Ansuel

