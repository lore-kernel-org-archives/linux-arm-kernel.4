Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85976606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=srlEF2QJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGALJn/R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i9JNV0ID
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=; b=srlEF2QJqzLSAd
	rIOywTdLt4/IaZp25SnZZsaTIGhyDiAWEN9+VyZPojg04XaqzRuLXnr07fIYGSA+RSBYsr7v11RP1
	hme0OAMv3wg91Bh0R8Zm8VMEh93bqQP2Urx/91C7I2ONh8YUGiPaHPHRfA0fsnQzk6VpEI0D8Xipp
	Nou7fNyywiDgV7rd0WXM5GTE8f4pGw8mNGmLyE2Cn8mOP39nzKfynHbERD82SiRCsH1how024CCPa
	ZsPiXo7fSicVuHNKX1USjR4nBPG5vUtEG/bWthiex3LQ405eQ9MiKGn/3xcbupYRA9iugJx+ZlIzE
	PuO8Hy6sYO6BgZkTwaBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7gj-00000007zYe-1qEm;
	Mon, 14 Dec 2026 15:10:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7gg-00000007zWv-3D9i
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:10:04 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkduN2298554
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:10:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=; b=EGALJn/RxC2cT+hA
	K3Twd22NYdYGvI5nBexkC+k9ZHQJpVXybscm2h8kE+TlqytD34jD2jh+p5nw5+sz
	rGSmaYvdxFaadd1/YXGxDSBY3HcpCExGCaXFCYb0PEW4dTOCOlXwAcutx5Z5Vl1+
	OJNv2mdCCVbv4IWRxwpKmfgP9DfYsBNNACnaaV2V330uEbU4XGjTkNnqs2FPJvT0
	xoYkk3x7AhXZt8lsEmzeD8gXq2YS9xJl2tH+iJjLf0+eYm/ngbLxC56V3/NL6NED
	SjoBl8+HAt3C9CPrjRQcyq+tOBLQtiT5S9L95Ymyk8MZN4VNl+yGvSMuoDLuc1ma
	SvEwrw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9amb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:10:01 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so1896222b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 07:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797261000; cv=none;
        d=google.com; s=arc-20260327;
        b=rjMzvTIeopDFQtEuVWSCquty8pqlorQPwX2wId5ntxZamVtsxcQhAn6rIeurSv0w+f
         2BCKn+JYiZMXZffP8dJcPn3hflIChd4F6nuHR33qCIIIYDPnR9t6W3xosAxw+kUl+Zo1
         34kC/WSvLCA1HmVx9U9CmAzgeYvyP5+9LbONZ7NS7rjaNJ8HlXF9pD/fVZSpNMMXgHik
         z0c93vMryfm7Ju/lQzQZaPqG9rJzUeW8BnzM+XeK97RIo9YMPq6Rvj5qWy1Ylg3HUGur
         iSxa4Dxv8ellg2RAv0/ABi3qxkqf5aYXRO9/YOgU06l+6bi/kj0kr+2OUldIDihVpOrn
         zEtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        fh=f8l+FeLaVhvLtKf/xXEs3VAvkUdivS+Lh1RYXfb5Ma4=;
        b=nr4yquoGXg6iX9Y0wWvCeaYHwwBx06bq9uhpJgh2XyIQdMXnIFswfMjnSee7quBBZY
         DuV8UyYJOeorTvVrqcZvX4NIZdWpYiA9Ckmgg97cRDWF1mvbB91GVuKxZBueWlRfrrRc
         WiRsVmIN1g86aIl9vnJCgGR1yc0NHLZM5kDmQR3CiVqIRdGVzqu64xN6sT9b2LlvR5X1
         X3YLRmSPPifh0zhqtyH3AcqemoIHtkBv9fXwcinW4OOHyq97LHIWkNqndC/AwZ/B33NX
         Q5Y0aJFLq0rF1r6g0j3n5Qq8DuRu0WWTlfgM86RweoUFU7FNVx20gkw25hNNxQMOk0/5
         TpSA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261000; x=1797865800; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        b=i9JNV0IDBHgvaXMKC+jU/ZOip/8J38myH87y4mQC1f7WBaeXKqMgjIBMyilnvv1Ifi
         G5redMyi1xaOHQ9jNzly+KBml59kNLv/xAWIO3cjtFm0GwhYiVyBnry4xuSB+37ERbUb
         3XfLc15xy8Z06pUTjmTQSiAG3zDTO9F25hCgswPharr9oqlINQ7F0u54QpTDamd4ITQo
         4vwaJIqL42Ngz0mZzptIGpcbcF5SCdhgF7Hc9zTM6Km9tBDtI5RT7tYb2XX+sLNM+WjD
         cNcO0664iIgxsFTCWB5RTE3zV0PBvK9WX8Z0Fx/+NQ3mnhhMEuBwP6fjGvLXyIB2GhTl
         J2Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261000; x=1797865800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        b=hHsNcWuuq9RMgBodWveA4crbMyvBHOgIMSD0Xl438Ph4YzrhLs8bZmvpIO7cvHR8do
         fqfh8+4Z/k5iLv/5fLb8HuXIsntNchqPOQ3FOJQUHCVV5IQUYdcBV5tuJ6b9lwnAgGOW
         SiWAZJxCE5eXR39o+5BilCwztYvwaYisXo+XQBVXbidRDIl8oMbLMHSD12hY7D2w3uq9
         qpH8bs76QboClTkIXnio2WR1D9jQCI058M0yD/R01t+jwlXdkaYK2gPv0BdrYbyonP5+
         niByGa4zxYK7sBOUQ4haEJHKcPaMzZJuCfPt3HBiBT8uf65+2O8aLPAi9pF6nzZi5d6m
         cX1g==
X-Forwarded-Encrypted: i=1; AL+hErFvSfGyQCG3/rBiAWuiasBIMpbPQL+UioiGO1wZIlP8aWo9eRe8n+yk0xPZnEruLyaDQHuPcHZ2QqssPUWt4nm7@lists.infradead.org
X-Gm-Message-State: AB4q+uEKcFLMYTCJL38tqZ1/YL96se/asAdY7FA65xn7qYyzKdhFUy36
	IJrgzhpwttt0xT282Eiy3Sxm6ta/1vxyWjJfHpqJ5NzomCJaKGDIgeoRMfyFUU19BBhTCB+8TMw
	LbKAKeplC5E/8dQmlJ+XOepCMkm0snvV+WNlTIKmdB6jjwOhKNOOvwzmaCpQZv15UoAFo4e8h8h
	Z9Dv49DMC2Axnu0Bf4QknWBVy2Ao2HtheX/8cNUnWkHcWIbonS0orT
X-Gm-Gg: AZFdTZfoCq60pE3GpWrCCaKkdvv1qYCZkNRH3pKBD+0W+wgPmQEj8x+mXf5OA5A7SmR
	/dKV2QeXwiDymPniBy0t04L91b+TNKzhI/zOtzLQWt3rfJEXf0Yog9pJw+lVBQDKV56RU3Uq9Ev
	0LttKikxTNlFPto3Q/hwcXAPKWLPJedIU40Y06yaLEEbYKA79x2JQGNUD6iTDVDvJsDFg5
X-Received: by 2002:a05:6a00:909e:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8e9ea8c54a8mr4548034b3a.38.1797261000214;
        Mon, 14 Dec 2026 07:10:00 -0800 (PST)
X-Received: by 2002:a05:6a00:909e:b0:8e4:bdfa:20ef with SMTP id
 d2e1a72fcca58-8e9ea8c54a8mr4547976b3a.38.1797260999688; Mon, 14 Dec 2026
 07:09:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127122236.4976-1-andrea.porta@suse.com> <20261127122236.4976-17-andrea.porta@suse.com>
In-Reply-To: <20261127122236.4976-17-andrea.porta@suse.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:09:48 +0100
X-Gm-Features: Aa3M54ppNqfii3BqY7tflIh9YkUkYPtV62Ys2TpTSQ9zJ8EOFb95XSqhn2FK1hY
Message-ID: <CAPx+jO-DTB3bjdwOHx2VcmhcS_2TP_EDhqsm9ojAiYoH-zgnDA@mail.gmail.com>
Subject: Re: [PATCH v4 16/28] mmc: bcm2835: Pass the CPU physical address of
 SDDATA to the DMA engine
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Saenz Julienne <nsaenz@kernel.org>, Stefan Wahren <wahrenst@gmx.net>,
        Dave Stevenson <dave.stevenson@raspberrypi.com>,
        Phil Elwell <phil@raspberrypi.com>, Dom Cobley <popcornmix@gmail.com>,
        Maxime Ripard <mripard@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXxkrYFGMWntab
 GMsQF+tf/j5qC7dXGcrJgkk4BZz3rNV7PRLusOum0AJrq6dhilSX8kEXcO2Vwp1/R4810R0rq5B
 nb8ykOki8UbSfowPt2K0gkLv6cfQUVbgb0/4ItXyErYFFccjmiGOMOJIb7UBz7fvabGZCiFDAzQ
 ZhJs+BE3g0MD8hExOwUMr86vcMIlyzbnzNOCnXOksskNXAFHnfropDJK7XVulByYdVZn22tjQ7u
 C/KPA5CQl6gjrJK3cM/TQJcSxd0AwP+BBz/mSoAZiDp4qpT2+U484wnag90NQlh0W6p39wpHwNk
 DfPH8ujCZ023AElXjfYKakk+XZPWsA9eC7cHiVKgRmvFsDnyxFT8y8vU7OhMGaXqN/RCNF0Tmb3
 KCziSf7+onOnCUVXHW2mLIrC0otJ0AzrkrFSN/UfbHEi9B/ZTXR5XF6dPvBI+2EEnYJXxMD/5po
 QwrOnjTvQwR0nqMIJBg==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2006c9 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=iox4zFpeAAAA:8 a=VwQbUJbxAAAA:8
 a=ZXzQLZOou8d7StLpO7QA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: hE9n1DWnoDuur1zOjZGl45oFHwFF-yn0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX9AP2RbYSMWuf
 A5AT47pimZX1AWwAy+4fxpdEG3tPE7ycTC+ND+LtmIVqRMwqwTyw/GHF6NZMDrO5PRqhK/6Y1LI
 1CuA/MTf4sZq1zB7+xDRbRoFfIORzpc=
X-Proofpoint-GUID: hE9n1DWnoDuur1zOjZGl45oFHwFF-yn0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_071002_926886_F316E37A 
X-CRM114-Status: GOOD (  28.13  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 1:20=E2=80=AFPM Andrea della Porta
<andrea.porta@suse.com> wrote:
>
> The addresses in struct dma_slave_config are CPU physical addresses, and
> the DMA controller driver is responsible for translating them into its
> own view of the bus. The driver instead reads the untranslated address
> out of its reg property, which only happens to be what the BCM2835 DMA
> controller expects because the DMA engine driver used the address
> verbatim.
>
> Now that the DMA engine driver translates slave addresses itself, use the
> CPU physical address of the register resource, which also gets rid of
> the open coded parsing of the DT node.
>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>

Assuming this needs to go along with the other patches in the series,
then please add:

Acked-by: Ulf Hansson <ulfh@kernel.org>

> ---
>  drivers/mmc/host/bcm2835.c | 20 +++++---------------
>  1 file changed, 5 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/mmc/host/bcm2835.c b/drivers/mmc/host/bcm2835.c
> index efd1903c3ccd..cea7b2b6d2f0 100644
> --- a/drivers/mmc/host/bcm2835.c
> +++ b/drivers/mmc/host/bcm2835.c
> @@ -38,7 +38,6 @@
>  #include <linux/io.h>
>  #include <linux/iopoll.h>
>  #include <linux/module.h>
> -#include <linux/of_address.h>
>  #include <linux/of_irq.h>
>  #include <linux/platform_device.h>
>  #include <linux/scatterlist.h>
> @@ -147,7 +146,7 @@ struct bcm2835_host {
>         struct mutex            mutex;
>
>         void __iomem            *ioaddr;
> -       u32                     phys_addr;
> +       phys_addr_t             phys_addr;
>
>         struct clk              *clk;
>         struct platform_device  *pdev;
> @@ -1369,7 +1368,7 @@ static int bcm2835_probe(struct platform_device *pd=
ev)
>         struct device *dev =3D &pdev->dev;
>         struct bcm2835_host *host;
>         struct mmc_host *mmc;
> -       const __be32 *regaddr_p;
> +       struct resource *res;
>         int ret;
>
>         dev_dbg(dev, "%s\n", __func__);
> @@ -1382,23 +1381,14 @@ static int bcm2835_probe(struct platform_device *=
pdev)
>         host->pdev =3D pdev;
>         spin_lock_init(&host->lock);
>
> -       host->ioaddr =3D devm_platform_ioremap_resource(pdev, 0);
> +       host->ioaddr =3D devm_platform_get_and_ioremap_resource(pdev, 0, =
&res);
>         if (IS_ERR(host->ioaddr)) {
>                 ret =3D PTR_ERR(host->ioaddr);
>                 goto err;
>         }
>
> -       /* Parse OF address directly to get the physical address for
> -        * DMA to our registers.
> -        */
> -       regaddr_p =3D of_get_address(pdev->dev.of_node, 0, NULL, NULL);
> -       if (!regaddr_p) {
> -               dev_err(dev, "Can't get phys address\n");
> -               ret =3D -EINVAL;
> -               goto err;
> -       }
> -
> -       host->phys_addr =3D be32_to_cpup(regaddr_p);
> +       /* the DMA engine translates the address into its own view of the=
 bus */
> +       host->phys_addr =3D res->start;
>
>         host->dma_chan =3D NULL;
>         host->dma_desc =3D NULL;
> --
> 2.51.0
>

