Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41F7606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nf/yDpo8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JQD4xwID;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C5OKIDFj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7O9QJ0WUM1fSAA2slEge5fhMvLgiGHu6ft36wuuluiU=; b=nf/yDpo8ccp4zK
	OSqJZsZ99dorx5b2hl5hBeZcCkLyxU34RpiktxbUN4/rJjXmd1WnZfIMbOHUT0tb+XkmHC6E1Q4rQ
	rXS0SOeBORYW7TOXc2KZucM+B8ZGsKgrX+4SPh05gcnAFUrPo9Ngg1Vhoecn3Rre4lyrt0HTn5dJ/
	KcAenzwnzyUVDCXKf8Qn/9ylbONw/Qvt8XROqzCenf9JiqO0BMa8h+/ojzCCoczLF5mwG92NUIawG
	z7QKALGMQW8lAiSlxW4gO8gzVV4HTMbUrgOC9cnDy/8r+5HzR/8GnLZ4vIC4+UUODin7yzju/S47k
	Pc8JFggMtHkx6Ch6a5tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY43E-00000005Eok-3eKF;
	Mon, 30 Nov 2026 16:16:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY42z-00000005Elr-2ZGN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:16:17 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjsZU2190739
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 16:16:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7O9QJ0WUM1fSAA2slEge5fhMvLgiGHu6ft36wuuluiU=; b=JQD4xwIDnwu+/YLX
	bi+P+rX7RmNkdbzee6r+5jcIIFrZvwgicpzzBT8LpaNx/wyioxZCu0oNiFZ0YEU6
	BsiYZEE0FoiOoJ9P4/IYrEUlftjTmWkw6/dH44yaCX1cBhwhnEiA3CeIfYNbd5tr
	F0VNkoACXAMsLK8dolsBmvlNcjCtw/9ZlocDcSJn2PwMjiN9Hp0K/D8fnpS/bTis
	Nhb9wIEpLT8TbE4VNDovYYEzeQ1rN6ev1DJmBLF3bxnT66V10vdYkicL7tlmFP55
	hcYWIMXQ5zWUf4I3SHW/8uqaU/M8Wikwea8fC5mmf/lNO+CMREqPYkCI0ZiQEY2q
	b8+MkA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dsfqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 16:16:08 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b45655b428so10133504a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:16:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055368; cv=none;
        d=google.com; s=arc-20260327;
        b=IiyGeHPoFbIAGEkPopUQsGIMBT+uLAPkMCrg5wJPpo7gZ7vv/gTkL2zGV25BrQ+A8M
         1IRNfGR1M+4kbgTrxdBAQyCgLkVTu/IQQcpRMMUswYaURRfX6fisiVBi/dsewkJEG4IR
         n5+Kp5Ew2Pmn/pnwy4OrF4YYiejQSPr+ikTbJmHl4lhpZraVqgHAmjsWBClfz7adIWu6
         9MH4rFRQY+WX3jYXnzjmSO5jMLGBSZ18Q5YM80oU9iR19N9qjDLDZfrkN03y/8gNHyJQ
         lmMGp9ZZqwip9SZ7Oqssx/w3w0d6uJZAAuq1DlTfrUjhBQOCv5b7YK52SuieSTrtpMjO
         vObQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7O9QJ0WUM1fSAA2slEge5fhMvLgiGHu6ft36wuuluiU=;
        fh=FB3gc7w5iah4EEvBMP7FizvqnlXLExZqwgZVPABXzOM=;
        b=BO1UiMG6FOv2/XZcC55WhaXyrLl43s37CduWy2ndiVFL/44u9Qua0l8BHxCIbfgYDQ
         OmFe872gkgEBgIC+Ru0kXzAGGyzf/3PP9uly5wAto+bwMBR9cd4Xpw60GnkqddmnoFtR
         20v7Bsj6TrWO7m1BOdHZrHLfH7t9HhfoftQ4pJLLdWkWbgzDGt6wRSqB/Vz6rnwcimm7
         jkovgOTIrCb9SsYpdVo81hqRbSMdwFocPXYVifIhXIzhfaBzgksOJrAptpUnsbqG6A9A
         6+zis8AYR0QLGTkis/eoCnkez1dFhzezfhiPROPazjI1RXRLJVqEf5mztGhOK1SHdZ30
         /4bg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055368; x=1796660168; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7O9QJ0WUM1fSAA2slEge5fhMvLgiGHu6ft36wuuluiU=;
        b=C5OKIDFjSXxBcAc0aRICt0RMEemsnJSPs/oEpULv1Xy+9V4XHk4LjUz3nCKb7bIaeF
         kYr9piXMhs3UqwE8t+mp893wH5W4E0ZwcY7VBd8dLdGWPNX7GuyiXKsFXIM18tuJ+4aL
         N4bWk66crSovk3496Af4BNrZHj0g9viCLIsSrDhNrnpT26Wjfr2TK1wJJLDSOLUicKoY
         C62YVxDjBdPHjUIW/TACp2dtTVEW6dIDJE1JnX3WDO9JWK0Gd8LtTo4x2KZ5q3V5t+5k
         XruEYaG07+jKrTjZB76oLdDr1e1EgOAEmB5Mxg6qwnXRftwxm86Br2iut1F48UWKUdvL
         Xe/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055368; x=1796660168;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7O9QJ0WUM1fSAA2slEge5fhMvLgiGHu6ft36wuuluiU=;
        b=MfGEyOFMxBqnPtk7fwlv+F8DHIdBpUBKCWS63CJud//yublDdoo/zn+/EiAuniqQwh
         bLH33iq2yQpjXc3SlX5Z2zuu8RrqpgaL9I5xlfyzk0bXHbWmWbH7zkc9RG4ur0SBoKi+
         XUsO7iO5nBC5L8Ww4tiECfz+VNemW0m4bBYVT/nrZRltsfFxpgAX1OUHeHtheJ589oY7
         k5GAllno4p0fJepfh5p8dokuwEtxy+LghhDjsPQ8TYpRn8jZ5QHXUoXKo03633SURL5Y
         PP2803IJTAaWlS3iW3D4ZFUaLEsIojKDJHGrqAMo+sNbOZA/2ytdfUmA8MCqqCSHCv8b
         THqg==
X-Forwarded-Encrypted: i=1; AL+hErFrJZyT8WLhRO9mEo9VXIxhSs0XsVZppHN/rq9j4s7kQ6t9W7Jgbpt/BV1rLWP4CLTWMPveWVj3SH7n8tIpSECK@lists.infradead.org
X-Gm-Message-State: APuU4Z8I22x2/XlycFMk0d12GfzvX9GE56Szwv6baox24ThUowpVwuL0
	uxje2A2Zrb+59sUxRFHiti9xpKAWejLb7sIIlNZf9SR+++B4WGgLr8/3sd59gU2u5bAmDdYQC/E
	GMtaKsw08I2bQHIleUdyVV1XsumS55GRc9/OlC3MPuG5vAD7YTKd4+TdHay7JSe8ttwFX6cua3t
	fry4i+wTMoF4wYWqk4PCfhEwSGiuLOzexpr4pSVN9jRjGC7cwF+FxO
X-Gm-Gg: AZFdTZd1+GVqAxlsVDtmcQvi4YsbwRgB7ntp5OqHQQ6VPDbAlcka63I5ry4L0XazsTn
	2Mv4iuyXiMwSdTS5vHi+jmdU0psYuLeA7q1jxvm4GyngcRGnAiIYLbjx4CEnuSgUzjwwuuwofPY
	G6o7ay5GqDCOwPnl5RWY7kZDu9y40BtorCXy+oEF7GyHrMX/e99SShAtKUyQ==
X-Received: by 2002:a17:90b:224e:b0:3b4:a63:d57a with SMTP id 98e67ed59e1d1-3b41c85306cmr35604696a91.1.1796055368145;
        Mon, 30 Nov 2026 08:16:08 -0800 (PST)
X-Received: by 2002:a17:90b:224e:b0:3b4:a63:d57a with SMTP id
 98e67ed59e1d1-3b41c85306cmr35604638a91.1.1796055367418; Mon, 30 Nov 2026
 08:16:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <fcfc5d38-2755-445c-8444-bd4c5b9c524f@gmx.net> <20261122075814.162099-1-artem122novak@gmail.com>
In-Reply-To: <20261122075814.162099-1-artem122novak@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:55 +0100
X-Gm-Features: Aa3M54ojBz5p33xIsbnAGyOYiytp0Uo5zCVqbUtiyNBSHGhHcuCaB54fwL4nrMY
Message-ID: <CAPx+jO9+Cf2HD0kBhf1_iFfpug0s_S0XfMJfP-A8z81oshUg-A@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: bcm2835: restore scatterlist after DMA setup failure
To: Artem Novak <artem122novak@gmail.com>
Cc: wahrenst@gmx.net, bcm-kernel-feedback-list@broadcom.com,
        florian.fainelli@broadcom.com, hemanth.selam@gmail.com,
        john.garry@linux.dev, kraxel@redhat.com,
        linux-arm-kernel@lists.infradead.org, linux-mmc@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org, rjui@broadcom.com,
        sbranden@broadcom.com, ulfh@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: tPYhT1_v4ko5_ChtzPcZdVsH5MGy1KeN
X-Proofpoint-GUID: tPYhT1_v4ko5_ChtzPcZdVsH5MGy1KeN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX3X/LoTtdTpFf
 Ntqvb0mYG8fQ9M1VDpaErJ4KNlp0maY1BfAbtZmdhlJUUFLhC3Tn09kx5MAwuTJ5P2LMYGfuwEI
 eq8Eljt6yQ8LOXwyP+5B6rGlhwtr1tQLxR1yn0Om0D6DI62P1qLY8Q6tAWs5uYGSm6Ib7IGDM7O
 ggf8EhQa9/gcLhx7ozZVwKUgTSaON8BITbGTYQjVBD4c2Lk62X4ALTF5Ob/pbzZxisqH675XZQO
 wMU2XlJRto/W4JL6eLQVB7rm/35E34j11d9AcHpQfyB/J/94tmA2isi+LoUj5ggKSDCuzEAaYd/
 q+WMy90qW9CYUBCVUitTZafViPFD6T7Td12S/fgOnr8nXaUZJDw4mkdhu4mnXG8qOK/IbWkpC94
 I5lNlpmDC9iC68K2qqEljfz9C679XLOSPECREEj88QkJyrlsaAKsUhxza1IiCqy3NLQ8SOj5JBv
 qUCsQcCLULohWEWozpw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX806DzIdRrGC6
 vwItMy8Nu+d+JGzXYf3Q4I4RJEvIj/RHa/GuUfwaL5iA2Fbx6FVG5neA3pFbYyeS5+9RB1yASSp
 nqzNYqf+XLBml6pJtRHF9qLV74sqeaM=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0da148 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8 a=CLIJw6kmxryOqRnP9BMA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_081610_233366_AEE82332 
X-CRM114-Status: GOOD (  25.12  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 22, 2026 at 8:58=E2=80=AFAM Artem Novak <artem122novak@gmail.co=
m> wrote:
>
> The DMA preparation path shortens the final scatterlist entry
> to reserve space for FIFO drain words.
>
> If DMA mapping or descriptor preparation fails, the request
> falls back to PIO, but the shortened scatterlist entry is left
> unchanged. As a result, the PIO transfer may omit part of the
> data, potentially causing corrupted or incomplete I/O.
>
> Restore the entry's original length and clear drain_words
> before returning to the fallback path.
>
> This issue was found while investigating a kernel panic on
> my Raspberry Pi server.
>
> Fixes: 660fc733bd74 ("mmc: bcm2835: Add new driver for the sdhost control=
ler.")
> Signed-off-by: Artem Novak <artem122novak@gmail.com>

Applied for fixes and by adding a stable tag, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/bcm2835.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/bcm2835.c b/drivers/mmc/host/bcm2835.c
> index efd1903c3ccd..49a975e984df 100644
> --- a/drivers/mmc/host/bcm2835.c
> +++ b/drivers/mmc/host/bcm2835.c
> @@ -449,6 +449,8 @@ static
>  void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *dat=
a)
>  {
>         int sg_len, dir_data, dir_slave;
> +       struct scatterlist *trimmed_sg =3D NULL;
> +       unsigned int original_len =3D 0;
>         struct dma_async_tx_descriptor *desc =3D NULL;
>         struct dma_chan *dma_chan;
>
> @@ -480,6 +482,8 @@ void bcm2835_prepare_dma(struct bcm2835_host *host, s=
truct mmc_data *data)
>                 for_each_sg(data->sg, sg, data->sg_len, i) {
>                         if (sg_is_last(sg)) {
>                                 WARN_ON(sg->length < len);
> +                               trimmed_sg =3D sg;
> +                               original_len =3D sg->length;
>                                 sg->length -=3D len;
>                                 host->drain_page =3D sg_page(sg);
>                                 host->drain_offset =3D sg->offset + sg->l=
ength;
> @@ -495,14 +499,21 @@ void bcm2835_prepare_dma(struct bcm2835_host *host,=
 struct mmc_data *data)
>                                      &host->dma_cfg_tx);
>
>         sg_len =3D dma_map_sg(host->dma_dev, data->sg, data->sg_len, dir_=
data);
> -       if (!sg_len)
> +       if (!sg_len) {
> +               if (trimmed_sg)
> +                       trimmed_sg->length =3D original_len;
> +               host->drain_words =3D 0;
>                 return;
> +       }
>
>         desc =3D dmaengine_prep_slave_sg(dma_chan, data->sg, sg_len, dir_=
slave,
>                                        DMA_PREP_INTERRUPT | DMA_CTRL_ACK)=
;
>
>         if (!desc) {
>                 dma_unmap_sg(host->dma_dev, data->sg, data->sg_len, dir_d=
ata);
> +               if (trimmed_sg)
> +                       trimmed_sg->length =3D original_len;
> +               host->drain_words =3D 0;
>                 return;
>         }
>
> --
> 2.56.1
>

