Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5728606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 21:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AOOF3PxF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dE4Y1bO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:
	Message-ID:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=; b=AOOF3PxFWhac8UvXtqWqbNKqz9
	vkL2YboOYSkJ7xKtMS7H1yI/3C1JQKQ/w9dJoShIcTGOCfe9qMYPUWb97zC3V969rjm2Ul04EbBry
	eV7Lo8IduVO098R7VvNiQwy4dXlrYHW4DWeI2Hgxw0L7nEeF7S+XMd4ZgU2ARf+YeUMGoUir1rE/l
	qaDPrF1uWhlTJ527lkFXBR1rNendP7aSexdTTZ10cUDj9PEatGuOmI3MyKHZ985hU4OnJ72/vG1rx
	kiaTvz+NZKgjfw5azIfcMjfa2/eoQG9m+ZRYIxUipd7nAreP/h0JKvQCGgRsOUEl7FkpveIKMg0fo
	KpgZKfbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZUH-00000000ErQ-2HEW;
	Sat, 26 Dec 2026 21:39:37 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZUF-00000000Eqi-1V7e
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 21:39:36 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38ab8092b33so6676991eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 13:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321174; x=1798925974; darn=lists.infradead.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
        b=0dE4Y1bOIqJfv+BlhwkUtZBhzKFMcTGLEpRG7cJHQhcVMvsC3GwTqxhrs5hNfP3c4v
         BJ24SvtHcSnzdQbUE4P9Z3mh+mBiFakHx3DZTaUROCsK2GYW3ntVK4lbqBzR6xNsMwur
         EqBbnfig9hmxXXTsT/ZlkF6aOv+ZAl3lrnm4YqV88Sp1+TqXk/+o1GqWYjVc24dd496T
         DGoGz73F1/KobMKpUdAMUVElSC0PWJz0qJz+l+BdkA/ZAtrTvgQ39cF1AR3vAVm2EASU
         Am61krbmLXntvr1lsAJC+5WFBedwB3qVWNVBavUvxPGXqfRS5HEtxISOmLeIJzgZa4jy
         URsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321174; x=1798925974;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
        b=pToWWJXXwJHlpBncz9CUIQMCLAdpMEvNoP56NYCQGxy0ExXllEzkD7JffTWosfvW/6
         Q7d84ULRqOYz2Mfq1ITHjWipO69Rkrklv9BF85VnwD5FwBLW0xbkNrz4NbiuhS7L7lKh
         agxfyJZDwQKe4cyInYrzWPioAW1DofGTFLB0k5Rq3+4RPSpTYGebCnA/EuaypLm3R/IA
         4VbvJyZU6x0k8Jk7pP+GIDkEyiWB7myl1OKpdmGFXq8X7joNiaPKR68HCygcb5l90ttT
         QlO08Hnft9wJCDou6fCC3+p1KilAzNYPhVmJRgVLJJ3eBTlw17IcQAMCAE6K3eVAdeKu
         ptHA==
X-Forwarded-Encrypted: i=1; AL+hErHiCj72zr0NPEYcJy7qZr2vt3ePIr5G52RAavBwvYip8ryH4YpR2wiGQPN8K2eZoWkJdwAmqNrxi1dFxsHLktCH@lists.infradead.org
X-Gm-Message-State: AB4q+uFlz5lEGvbyYPCvsfvpt7MMnbwjq9vQngPKyURbh48QIB3xjwjE
	ym0AV+/bqM9g3cQ5WFTz1M3Zsh2BQvoLA5Tk6sRvArfBmqCI+kmkCSsg
X-Gm-Gg: AZFdTZcao8Bokp9MuRa5spRhMTJlDMgHa7O5lUAWbUmtaykwnfl8cAjVCv/cLuY4Va3
	W/E9mPj0geodQxEnA+frvnfRJSXjkGSG2g3domU+Eo/USWluj+aduuyNXoP49D7PPASKwm7zpPm
	aJHy862OIEmHyT7asshzfqF7vxk8sqQd/3YeNB/GQMZj5ZDNX6lItZlLGKACoNYbF/1JLV2xK2i
	ltnt9NNBxpPlNcq207OvgFHfqidaJaiE9TJrxyL/FTmrbdbrXSDdUN/3zTz80QfaqfoEZ8o3i40
	t443OpQYhLU5VLDk30iPjk/aXm1vBnelpMou7KzCvqo1O6wDNvB4j+8fzJ1genfaGfaIbU4ml/K
	SHJ2hadO2f1VHKzeRX6e9Rc+ZsuuIG0l13xsnZMXsRNhLTNom3b9ru6UMKh2hr/OkrPxYOP/HSt
	0UsQO8yexHHq5rqZTCLf5vY5KLlcurRi70oO4A083rcf8GTTZCPFL3k7p03Cv1O1ZzZPQ4f6AJb
	VFKruu9Fzc2YyEcvVbTZQixIUqAG2NuQfi4g9e+Fom1uGXvXRtUxMu2lCHhF4eEusAAZ8ydSVcG
	ypLq/9wjGf/rNU90hllJGtIM63vuyhDqDJPm9fdUQF/ujuW4Ld/LNmBMfQkp9hIXHNQ8tutjUvN
	CiwnbD0tu0HJJbQ==
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr21401290eec.9.1798321174181;
        Sat, 26 Dec 2026 13:39:34 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm28498601eec.20.2026.12.26.13.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:39:33 -0800 (PST)
Date: Sat, 26 Dec 2026 13:39:33 -0800
Message-ID: <405e3f13529784cb852e5a11a01a1e1c@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chen Zhong <chen.zhong@mediatek.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/3] Input: mtk-pmic-keys - Tell press from release by the interrupt
In-Reply-To: <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_133935_435140_8FFC4DD8 
X-CRM114-Status: GOOD (  21.41  )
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

On Sun, Dec 13, 2026 at 02:04:20PM +0530, Venkat Yadlapati wrote:
> With separate press and release interrupts, the interrupt already says
> what happened. The debounced status read back may have changed again by
> the time the threaded handler runs, which is likely on a slow bus such
> as SPMI, and a quick press is then reported as two releases or two
> presses.
>
> Use the interrupt when there is a release interrupt.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
> index 6f14318f3b87..401e7143185e 100644
> --- a/drivers/input/keyboard/mtk-pmic-keys.c
> +++ b/drivers/input/keyboard/mtk-pmic-keys.c
> @@ -207,11 +207,18 @@ static irqreturn_t mtk_pmic_keys_irq_handler_thread(int irq, void *data)
>  	struct mtk_pmic_keys_info *info = data;
>  	u32 key_deb, pressed;
>  
> -	regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> -
> -	key_deb &= info->regs->deb_mask;
> -
> -	pressed = !key_deb;
> +	/*
> +	 * With separate press and release interrupts the interrupt tells
> +	 * what happened; the debounced status may already have changed again
> +	 * by the time a slow bus (SPMI) gets to read it.
> +	 */
> +	if (info->irq_r > 0) {
> +		pressed = irq == info->irq;
> +	} else {
> +		regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> +		key_deb &= info->regs->deb_mask;
> +		pressed = !key_deb;
> +	}
>  
>  	input_report_key(info->keys->input_dev, info->keycode, pressed);
>  	input_sync(info->keys->input_dev);

Sashiko's concern about IRQ ordering seems valid. Both
mt6358_irq_sp_handler() and the SPMI PMIC IRQ handler dispatch latched
bits in ascending order, so a quick release and re-press can run press
before release and leave the key stuck released while held.

Did you hit missed presses on regular taps, or mainly on power key
wakeup from s2idle? If MT6363_TOPSTATUS reflects live debounced state,
we could report the edge from the interrupt and then check deb_reg to
reconcile if the key has already moved to the opposite state.

Thanks.

-- 
Dmitry

