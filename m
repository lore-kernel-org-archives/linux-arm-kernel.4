Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9903A606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 03:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FVV2TuEk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckpvxbvw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=olR8Ug2udPDUCBTP5WwFZFMDW9DOt4CFcRT7ji36C28=; b=FVV2TuEkXBk6M2
	2yG1GcrZX8oPPZmAOdNXIJ7L0jyKrOf7setkC9ou8JrVICZZAQaZpww8yyI109MRTB+RhpLAzB3Nw
	xfySsYiQP8BGPh922u1oYN9RL0kDYFo1+10EjOmtdQIenQSGTlD8XRkM6nB4UQyYjna0eV193fVYK
	BjpXJH21bGXHfOqmX58/Z+mVS4U9qkmilF4khebJlJJI+5cadygbWKCV30W5sT/8jcyWkExlaI7Pw
	DZW5ZUf5sdr1EqWWZktEmV4oY9Z5yW8XihR5/08nPNCv5E/fCCE0IwbOze9pXBf1SI2IeSp3wWphc
	kfT+VONWVpGkkm859YHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwiM-000000067Qs-2KC4;
	Mon, 14 Dec 2026 03:27:02 +0000
Received: from mail-qv1-xf36.google.com ([2607:f8b0:4864:20::f36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwiK-000000067Q5-30GZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 03:27:01 +0000
Received: by mail-qv1-xf36.google.com with SMTP id 6a1803df08f44-92134c4592dso31006356d6.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 19:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218819; x=1797823619; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olR8Ug2udPDUCBTP5WwFZFMDW9DOt4CFcRT7ji36C28=;
        b=ckpvxbvwHonboUfv4yF/csZ7LpfTUrMQzzHS2XIs/u8a0xZHlnw+mIoaMc7f3LrM6D
         9HmBsXou4ugHOSQmOBP7YSEpfwcimkw8ckBTj5kdXp1ExzrVtd1PfVulqCYA96Uj/Lq7
         x4DgpYaroD0GIx6bzX1iLpxpDvEbMIvREGzVOBRW1zHL1lsWAWAwgy8aEOGmAsWFUDg7
         wZIV66XRdd+1ugLhca5WNgYBVsA9ppESf5lVT3RD/Pt3wEvrVA2QGfw//V5+T9S4Nuj4
         ZwohboHw6rWBENrCDS/mpvZFq++y+q4G4TP/BEMqlSb8UCk8WlKSP2WmWge62gSoj97J
         MA2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218819; x=1797823619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olR8Ug2udPDUCBTP5WwFZFMDW9DOt4CFcRT7ji36C28=;
        b=LbEth3sdivFhl3Me2VObD8dUX4N1X1fJp9k1jQvOu7kMd6CW1vYTZ9SfyDUUcje2jH
         573/6rNmmbx/8RH78bRRr9pDbyfcdEjXslhjj3FrVvORzdh2EVxDpi5EpeIu8777wd6L
         Ofs77glFZbI5N7wpckGjkMSydSoRHN1kFAH+UY+Zm1f0Fpe1GwCBs0Wdor3rrZSWYG+S
         NQyDUTonm1nbWelb9av1gAlW3VJ/A46fgbZbK8R1/IvxosBdJDRc66qNwJKVrVTILsPM
         McUaV0sEIbqto02oblgf6wpsECatmgcoqEWBGj1M5bR1N7qR+SLe//sL/uJ+UkDGQm+Y
         Wmrg==
X-Forwarded-Encrypted: i=1; AL+hErGLxnt+Yby6KCyFC1x6N8Ow7bOXyjLzdvEGGA+T4oiCKqtdx3WUh//XirbQD8eVl+X8dwN3+IUhTXqDY29Bhd4j@lists.infradead.org
X-Gm-Message-State: AB4q+uFauCh6QHTslXGl4nYThUSPF0SFi6dZihCsR70o7n+7Pt1FcaQ6
	W7/z1HcwcaFSur0/G1HdRO3F4ZsCzqmuOumpQLEhA2CNkGsoYmdjXvYOC6aEeUTdlzk=
X-Gm-Gg: AZFdTZfvqAsXvHFRKSTlEhyg/MnJQ87DhiaTSIme6uMW5vO0aj1sp1VKvKMoLopbkMy
	lryYpO8kVdmeQzDyCXGE/Zj9UpvBETvPE/BL/s/pcEE2hG/RDlIcQA5/FgQnP1TxPV1AEFAxeEG
	s/tFUJiHxblTv0bfxDr42wFGrzVSrTvzl8A3PNFxgfIPx2i/IGV/Ioyj1fP0foh8Qt4dweAUvxU
	NyEWe8IKbzlFSBiw4w2SD8llphiTuZRD3KI7advp7rgStz9LKToKlqSY1iVHZKfVQo8FlFl0lh5
	o6EsNWtW4RGITdMqsuI4EW6D+l8eTM/KgvNs2RzL9305urbUe+1vTCKnlhIRKHwOgRd8np0UGTY
	2K5I3RnRZbA9RmzUZ7Q5OsOHrC6cAc16ko01cMxxTfPPCkRmfzZayIy6fyB6A9alGiai9jPVZFO
	ZiPcj84LsjEPxZ/X/AnOeBdt6Ysf+eLFM5AhSMXb6OYVylUytcPJIwVQWfj6jGRRBHkZG0oOx3V
	NQh+ZnrSZ+0EaTmOZa5uC2Wi84UpeDzHEwKQtEHLrENEA25GJFPLUTOiUGmhT35ZEZ9WMnQHLuY
	HFkvitVHo4ylHpOpdgIL1yslB6RNQpp7DI8mrrDvYv0LyRdLdUAhJDWelekFIxvp0fHqUpAoeDB
	jvkWimFSavopnGdou3AxUtjruyh5lZs3YpzrxeyExcMHQ0a8+HFg607M22NtJgOgcC3UkMsFX2A
	==
X-Received: by 2002:ad4:5f8c:0:b0:921:bc70:229b with SMTP id 6a1803df08f44-923fc19eb87mr109979436d6.14.1797218818908;
        Sun, 13 Dec 2026 19:26:58 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c9b61fsm26270716d6.41.2026.12.13.19.26.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 19:26:58 -0800 (PST)
Message-ID: <59899d31-c6bc-4243-a40d-3702081bf75c@gmail.com>
Date: Sun, 13 Dec 2026 22:26:57 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] spmi: mtk-pmif: Acknowledge RCS interrupts in the
 thread handler
To: venkat.yadlapati@yahoo.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 =?UTF-8?B?TsOtY29sYXMgRi4gUi4gQS4gUHJhZG8=?= <nfraprado@collabora.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 phone-devel@vger.kernel.org
References: <20261213-aries-spmi-rcs-ack-v2-1-0a761dabc0b8@yahoo.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261213-aries-spmi-rcs-ack-v2-1-0a761dabc0b8@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_192700_767378_9F203C5B 
X-CRM114-Status: GOOD (  20.59  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for sharing the patch, I used a similar variant for porting
Moto Pad (2026) to mainline and yours work on my device as well.

On 12/12/26 11:53 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The RCS interrupt handler never acknowledges the bank of a slave whose
> interrupt it handles in the SPMI_SLV_x_EINT registers: the .irq_eoi()
> callback that does it is not called by handle_level_irq(), used for the
> child interrupts when the RCS interrupt was added, nor by
> handle_nested_irq(), used since it became a threaded nested one. The
> bank stays set after the device driver has handled and cleared its own
> interrupt, and as the RCS interrupt is level triggered, it fires again
> immediately and forever. On the OnePlus Pad (MT6983), the interrupt of
> the MT6363 PMIC fired 100000 times in the first four seconds of boot,
> until the spurious interrupt detector disabled it, taking the power key
> down with it.

[...]

> diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
> index 36329eec2bdd..1ef94ad1f58c 100644
> --- a/drivers/spmi/spmi-mtk-pmif.c
> +++ b/drivers/spmi/spmi-mtk-pmif.c
> @@ -528,6 +528,14 @@ static irqreturn_t mtk_spmi_irq_thread(int irq, void *data)
>  				continue;
>  			}
>  
> +			/*
> +			 * Acknowledge the bank before the nested handler: an RCS
> +			 * request the slave sends while it is handled is then
> +			 * latched again, instead of being cleared with this one.
> +			 * The interrupt is oneshot, so it stays masked until the
> +			 * thread returns.
> +			 */
> +			mtk_spmi_writel(arb, pbus, bank_mask, i);
[...]

The comment is a bit long, I wonder if this would read better:
/* Ack before handling to avoid losing subsequent interrupts */

Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Moto Pad 2026 MT6835 + MT6377

