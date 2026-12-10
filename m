Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAF3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J2rgf+VH;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7MzThuf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B12R+IWK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=; b=J2rgf+VHrX+Jy8
	n0fxR8E4NWk7CQBYTrLxHxrqQs9hlZ7M9ED03EjixWWOfZZZBGJNUbwlQb7qOoieBI6ljbowbHu2S
	XfZRNwzQO00cqUJh3JSQipVAulm91xNoee8KGoSGPxexBqUjfukDNNo4MnG9lRpR8Jl0Kp0fLvRY8
	1eml7bUiOedBg63Md4GOSoLtIL5n5P6sRXvyE9emUnFDMrYebH07o/l0s2rqAbmWb8uHvVn5dOGHS
	doWN52VFzOuoWYwpFWQSCCljJPSOtLV9tPVZXl5wVeSG98ownPxGF7ZYVWtiDLptNrHFngOrKsfWb
	O7f+hSuST3zBfufLef1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjAD-0000000GKy7-0iDx;
	Thu, 10 Dec 2026 18:46:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjAA-0000000GKxi-1cCz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:46:43 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFweKS2667640
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=; b=N7MzThuf9nq83wHu
	4/t78+ZYQ/QZonQk8wvi1+V0oi6p9KUBneB3VCEV5dP34PnHyYWWkh8aXpitQ5k3
	Kaz3d8Mm/DK0MWJjihteKLq2wMhVaXrGDlvmpGPClxkeFK3hwG7F7LBy2h4PTpOz
	ItLSllH7yXTmwMW9Ne6aD7ENrJ3LcvoVFHKWprSEYcwnovWgDzglVQAGUpp+VT9p
	o5R2FMKR0XdZTTOwF5LDMf1c2Fwc5+tcKGcY/UzgEVSClu9vG6ftBZQSy7KIoCtE
	h7t4+DYT7Fcd8YvXKOf3MO2Vdmk3Epl0iimQ19PQ+/nDYyFHmDsGTLCs6aKaRSbT
	4jPS7w==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s2cs9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:46:41 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5b37993ecso494281c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796928401; x=1797533201; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=;
        b=B12R+IWK3T50mehSwmpRzpOGAQ6S4KQqQvmp2xKZPLadtx4/3PF2egMDduje9IN5Ae
         QyRBfcnKmbIsCdiLlyR6B88v0gqOGACKR07u8cCViB023QX1vpVx07Z2vv9XtrLtIIRb
         tNVG+s5w/1VSkykrW1PjcaNaNk6KHvIi2STrsvuo9EGmCc6V2xd8L1zOAxLNVie256RS
         yz1iU487V5pU12bDrHunGTpO1ECToc5bSarI/1Gg24Fp3imdsN8nzo7XwolePbeVe/jB
         u0fL2RTb9lIFnPEV4NVnM+ZFgHx9gegpBGD50aF0hFMTuNoYgau6PfyL3zmvy0Fkrvaq
         ypJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928401; x=1797533201;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=;
        b=KL09NDYL+vv8P73WYZu2Q7J4l7HKb5/py9A9+Ej0K7ui0T3URyknT5PH8C15C9sKWy
         sjv8F1+dWtzIlyVsGdjNFwTmcUyXEZe9Vs86IrYAt0v/x9WNGtmXWrhu4TRkcmS24cUh
         QFpkq7NufrvuQG7oCzkusz+V7A9AV24rkcN/AOiExyhOa66BDzzyroh9GUfBFAnmYWSw
         h3VllQduZzxIYPzGhWjOb4yLw/VAY8OJQuEyhWxwBhQquuJ2SUYEgpx1zVPqtq1Nxuxz
         BOmgivbiO2PKFjQsycsDROt/Yg9GVcvbUaL2zx0bG8JPxlNxozkdh7wZRRzFxHOQd13U
         sXBA==
X-Forwarded-Encrypted: i=1; AL+hErHQBd9JOItYMgRpqucS7WurmeJ8K3K6DbK0T2eUapvzUrvZI5XljkRUNmZbNavfAZ/WDPZnkZeWIdy45HMOOCBa@lists.infradead.org
X-Gm-Message-State: APuU4Z8pGFx1wUGj8EAN41nBxBayvILDKD+VBqC2Gr/thqnpGz70llvk
	fsNsw19T33LzL+TTTCNpOE2PN6Oa70FX9tP2allNfw9sSYu6jfhyLnWbd2iuC3eRFSyIO4kBgnd
	QBj68bE9kyLFOCwYVf8/BR3Ub5Vev7xVR4hGlIgaAWsottw/ZnraotVhZukrKza4rr1wXLKWs6R
	+h9Q==
X-Gm-Gg: AZFdTZf9wy0Kp5Rx8JjkoKYP1m0zj7TOQJc/QeFJ9flqDxB7v3QyFOF6sRCz87U+8XD
	aLAFQmNhk48tA9I8xCXXoqpLpov7nSOoY19B9fHMSVRm2wzymEVl7uT0HB1h29WBgtRGZElFtIJ
	95dFDCu67pWYg5ADMrdwokjnnah2I3bFMh0Z7gQaT4wOhWt/vUdlVis6Ur3UsPZJhLuhr8HxhwO
	u7rQBwp2EBZZiRGxdvcaP3AJj+ouN7mi+l2axH5VyjuyVjhJy6kBk/ihadCYYhgJhNB1OBLkrA3
	hGKetT6+bJEuNvyi+GjKR2bi3AALgi8vR7DPo12XcPxwole8TBNRPArEjf+ybXUHgrjlYDeiJWk
	gure1JXeEAAOlBidNgsj2a2tSUs73hht5Y4FJ8xAVSgqOKVqTrimiWM20h5LrHI5uCtiMfrWMdw
	==
X-Received: by 2002:a05:7022:b194:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b614d05e4emr437161c88.1.1796928400930;
        Thu, 10 Dec 2026 10:46:40 -0800 (PST)
X-Received: by 2002:a05:7022:b194:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b614d05e4emr437122c88.1.1796928400142;
        Thu, 10 Dec 2026 10:46:40 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b615761ef3sm294712c88.11.2026.12.10.10.46.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:46:39 -0800 (PST)
Date: Thu, 10 Dec 2026 10:46:36 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland
 <samuel@sholland.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
        stable@vger.kernel.org
Subject: Re: [PATCH v2 6/9] mailbox: sun6i-msgbox: Free IRQ before disabling
 clock on teardown
Message-ID: <20261210104636.00007e4e@oss.qualcomm.com>
In-Reply-To: <20261210142101.2525555-7-lee@kernel.org>
References: <20261210142101.2525555-1-lee@kernel.org>
	<20261210142101.2525555-7-lee@kernel.org>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NCBTYWx0ZWRfXwWhtT2mJn58H
 e1/ZtkVkYcJVus4R1vVfGABDATXQtaz1k1lPsXzqFE4uOw8zFlNMJECivxmTeTwyId1qWFU/Otz
 g1IKF4AW3WUNwNdE61upFG4mvtjKR7f+W/4Pfx/hB+VYYdKxZclV4rXqMLZdrsWKYcqu5m0DQvb
 07Rh5DOfPdDMgiJtdtyS+bc3RdPI9D/8HWZVr5mpkqov5JP6wdTfyHagb96wDNPHTcPO5uNfzLB
 rB2QQbfbR9FZll4dr+U59H1IdGNco9clgd9zj+d2r4slVjSjmneUE60sIErolh3X0HUBSlgNnnb
 SDpqdWOLVbK7CCXXAGsAgOKSHWH0UQ92M6x1v+yU6SDIodtFXzIaGGJzEa/Gd9WgptxASCZVLjo
 22j5c0a+7Umj3tAl2ZyfVwq7zkwnTCqyeEof3dDZpknxW10xPkbWCTdGvCIFKUWmoK6Vay/t+7n
 kJyHC9QqZFJHEW0aweg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NCBTYWx0ZWRfX4laPmewPyO36
 CX3rjISB7/GPtHOB754dgVK5QB4wdqhWo0CPqPkLu3rLxk4hRwOye7zjBx/yEJDvQKBDjK3HE0i
 E6Jke8HjspvNRBabfA+uLncx/Ci3Me4=
X-Proofpoint-ORIG-GUID: c_jIpBiKyTRFCUV1vTSkq4E8LWQPWoQJ
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1af391 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=waC51jCjZnUow5u_IrQA:9 a=CjuIK1q_8ugA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: c_jIpBiKyTRFCUV1vTSkq4E8LWQPWoQJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100074
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_104642_447965_3898425E 
X-CRM114-Status: GOOD (  29.50  )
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

On Thu, 10 Dec 2026 14:20:28 +0000
Lee Jones <lee@kernel.org> wrote:

> sun6i_msgbox_probe() requests the interrupt using devm_request_irq()
> before initialising mbox->controller and mbox->lock, while
> sun6i_msgbox_remove() manually calls mbox_controller_unregister() and
> clk_disable_unprepare() before devres frees the IRQ.  An interrupt
> arriving during probe failure or device removal can access unclocked
> MMIO registers or freed controller data in sun6i_msgbox_irq().
> 
> Retrieve the IRQ via platform_get_irq() and register it with
> request_irq() after initialising mbox->controller and mbox->lock, then
> explicitly call free_irq() before disabling the clock in both the probe
> error path and sun6i_msgbox_remove().
> 
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-b10c9846-995f-40c3-a18c-97b9cb0d0611
> Cc: stable@vger.kernel.org
> Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
> Signed-off-by: Lee Jones <lee@kernel.org>

Dumb question from a drive by review... (waiting for an LLM :)

Is the mbox->clk used outside of probe and remove?  Doesn't look like
it and if so why not devm_clk_get_enabled() instead of manual enable.
Fairly sure that resolves the same ordering issue as what you have
here and is simpler.  An not particularly adventurous follow up
would also use devm_mbox_controller_register().

If not, this is fine.



> ---
> 
> v1 => v2:
>  - Collect Reviewed-by tag from Chen-Yu Tsai
>  drivers/mailbox/sun6i-msgbox.c | 22 +++++++++++++++-------
>  1 file changed, 15 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbox.c
> index 1cbc4d478beb..4c5669035420 100644
> --- a/drivers/mailbox/sun6i-msgbox.c
> +++ b/drivers/mailbox/sun6i-msgbox.c
> @@ -12,7 +12,6 @@
>  #include <linux/mailbox_controller.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
> -#include <linux/of_irq.h>
>  #include <linux/platform_device.h>
>  #include <linux/reset.h>
>  #include <linux/spinlock.h>
> @@ -48,6 +47,7 @@ struct sun6i_msgbox {
>  	struct clk *clk;
>  	spinlock_t lock;
>  	void __iomem *regs;
> +	int irq;
>  };
>  
>  static bool sun6i_msgbox_last_tx_done(struct mbox_chan *chan);
> @@ -255,11 +255,6 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
>  	/* Disable all IRQs for this end of the msgbox. */
>  	writel(0, mbox->regs + LOCAL_IRQ_EN_REG);
>  
> -	ret = devm_request_irq(dev, irq_of_parse_and_map(dev->of_node, 0),
> -			       sun6i_msgbox_irq, 0, dev_name(dev), mbox);
> -	if (ret)
> -		goto err_disable_unprepare;
> -
>  	mbox->controller.dev           = dev;
>  	mbox->controller.ops           = &sun6i_msgbox_chan_ops;
>  	mbox->controller.chans         = chans;
> @@ -271,14 +266,26 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
>  	spin_lock_init(&mbox->lock);
>  	platform_set_drvdata(pdev, mbox);
>  
> +	mbox->irq = platform_get_irq(pdev, 0);
> +	if (mbox->irq < 0) {
> +		ret = mbox->irq;
> +		goto err_disable_unprepare;
> +	}
> +
> +	ret = request_irq(mbox->irq, sun6i_msgbox_irq, 0, dev_name(dev), mbox);
> +	if (ret)
> +		goto err_disable_unprepare;
> +
>  	ret = mbox_controller_register(&mbox->controller);
>  	if (ret) {
>  		dev_err(dev, "Failed to register controller: %d\n", ret);
> -		goto err_disable_unprepare;
> +		goto err_free_irq;
>  	}
>  
>  	return 0;
>  
> +err_free_irq:
> +	free_irq(mbox->irq, mbox);
>  err_disable_unprepare:
>  	clk_disable_unprepare(mbox->clk);
>  
> @@ -290,6 +297,7 @@ static void sun6i_msgbox_remove(struct platform_device *pdev)
>  	struct sun6i_msgbox *mbox = platform_get_drvdata(pdev);
>  
>  	mbox_controller_unregister(&mbox->controller);
> +	free_irq(mbox->irq, mbox);
>  	/* See the comment in sun6i_msgbox_probe about the reset line. */
>  	clk_disable_unprepare(mbox->clk);
>  }


