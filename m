Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB1A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 07:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MzGiL86I;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O09NcG6G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sNk1UvWK86XbBtHj998vD2HbENTvlpQ/tf3Z86wzFYs=; b=MzGiL86IAa8UuXTh9uKp+tBCsx
	FEs/jA9/LNGW8GHvXMBzfmUwKATD6ZrNKBUnCIEocao0GBEVjnYjbdnpvtCUioA3uxB3WaIKYmW99
	a+Y6Bp7JG/NiAw8/Nfi7Wv6vCqOQUdd32rcGwgg0epThDviX/SnxhlZ8VEDb1+DQ2DZv6kzcATjjT
	UQp17KcLJaCbEMwSKiW00lsw2IQTQEHEUhUxejZJp8IkBpuae/F+IcN1yFE+F6h2lYsppHXptjB9O
	ZZ6KPSU2KDIhAZGTg5DvSSFaJPkzZ4a2/AOUo8HOmZ9gkRcJ0Lhvb+VdNA3cm0c6jB5c5BfvnKeTI
	VWI2v7Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSJm-00000001Sq1-3otB;
	Fri, 18 Dec 2026 07:23:54 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSJb-00000001SnL-1PQT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 07:23:47 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso1120001b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 23:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578622; x=1798183422; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNk1UvWK86XbBtHj998vD2HbENTvlpQ/tf3Z86wzFYs=;
        b=O09NcG6GeVUshOAYx24JqVVCgKCuCsxHlW3+seYXgDKYkJbVxt6Mxd1MwgG6OGQmnC
         kmoa88FcDUmCj39XZgfRr9bZytGlbF5n+bMFizu/qmbJB+Rp5O0CFAtrGOPnzl4k2Iw1
         qh+Wk+ucw4IZ68wJYm7Vo7kDnAepQ02zFNb+i4d1cEJGgz/GQV7fM8kSXyfE/BaycnUz
         duDg91x175UcrgqV8/8JpSHEr2M7msszjL9POKiJkGHYIU1ij9EL51R3BwLkN4zU8jcC
         B3+DngmZKvoVcJVLtpz4vmQDYPHZcZ+hPAxO7S5RtTp3mJdJn2MR8XNO0rWzII8ox0Bq
         ceUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578622; x=1798183422;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sNk1UvWK86XbBtHj998vD2HbENTvlpQ/tf3Z86wzFYs=;
        b=ScpjGSVXpGmwZVDOLKp2wZlgbxu91SZwd57dZwzHJ7qYO97ohPxLWetQUKA4Rk2Pdw
         hFXJjReEJXHUCpqb/6QATnc6WNvBfOaCbxUWpkoUlcO8DphpLH9nXE0hclNjbjL9wlxc
         D6N2a+ZxuNo+X3o7gPkKnoMe/8heZ3c4wbXNnTSz5nGhPyXsWcUNmZrkHD80RIlkwN8z
         2bKdus1lMn+8rwCvDqRRThuoFmLbkdNSs8sGTQ6Tcf/MZbvOeOGlhBqOFkOcTSxxFaAB
         eMbHG41MG/aZhGO1pBl+0k2qbX+VlCajh42jk/UoMYdfd84n5kAdWoIJLHoaocdYG1Dq
         4ITg==
X-Forwarded-Encrypted: i=1; AL+hErEBbXmB/dRyD+tX0q/SddjoEJhltlfi3dBWXX3ZT/6CXXA8drNvkCKgRSyMa4F+Fbn0aMWP3q/1LNX2LcQ9mn4L@lists.infradead.org
X-Gm-Message-State: AB4q+uFhVjoOPCkw0ryhP4rGXPDocJwoImnRZwBFUi3kp4t8BylnDxgL
	mMFYdwaZospIxDADkWy2XKVeHwWoqSS7RI4A2rIc/clwFZmp7E5xCXW1
X-Gm-Gg: AZFdTZc5MTQXbXXY45FO/9vBtqUyaZkCKme34oaUWNHvSpjCiFr9PhBatK4zXCYz6+n
	4oYGKvjQ7ur/qpuE15eI1I0HMJ0TrMapTP2Gbncbkcg7EWYsi19VFddlC9JnZwKu7WraTOxBFrC
	qKfzVs3vZwXn8EOfTucI/9qzE5cXhe/+E+Er0To6v3lJwqg56MsVbTJ32FfZreP9MjKMIaSK1d8
	ZP7TZyOJV4mL9WiwufdPRRqonMnbiBywCxozoc3PKDLvIg1N4Kd0n0ptMmTLl43ULwhuLXuZgwi
	C2UM9MxdbhTzg9f4mbsIB8eRnJoKKCMXMRJlly9PmmZ6O8Qrl6OegojKDczKU1QXkX2Nsd1BKy5
	fKEXhFwOr/E4W/QxXHCVTVzQrYsqoHhwLw9Dq9i8kpP5Kj08EvASb1JVKlJw8oBuTbPMioF7wsZ
	aWYbdhZ458QOa4X2lH47VCizGNDeXAtXh4RjdFOJTQ9iZoH1K3RanzWYdTiv/4XRqhOKdoQtxhX
	dL19+0YGCV88IGuY9+QcJ4210X077Wj2ssh6J0vWMckw86skrluWmpphIFe8wFbUtw/Bqx1thcQ
	6CuwCSrrL6KeNOldII4z1AnLGm3oAjU/3xy/oD8I1D+T2aYIOY8W8Wj6fCTfeEnBuwLCv4lB+eB
	2JqHHQwvjAGbS9dygOJ0PSDQdRKwY/0d+clKJiBln35kQnw==
X-Received: by 2002:a05:6a00:3496:b0:8e0:8606:43d0 with SMTP id d2e1a72fcca58-8f22c5da38emr1112583b3a.47.1797578622406;
        Thu, 17 Dec 2026 23:23:42 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f227b332fcsm1379591b3a.20.2026.12.17.23.23.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:23:41 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Heiko Stuebner <heiko@sntech.de>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Hans Verkuil <hverkuil+cisco@kernel.org>, Jonas Karlman <jonas@kwiboo.se>,
 Sven Pueschel <s.pueschel@pengutronix.de>,
 Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 Weihong Guan <weihong.guan@gmail.com>,
 Lukas Splavec <lukas.splavec@puresig.cz>,
 Arun Iyengar <aiyengar1990@gmail.com>, kernel@collabora.com,
 linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 6/6] media: rkvdec: Add multicore support
In-Reply-To: <20261211-rkvdec-multicore-v3-6-4046795546a1@collabora.com>
References: <20261211-rkvdec-multicore-v3-6-4046795546a1@collabora.com>
Date: Fri, 18 Dec 2026 15:23:35 +0800
Message-ID: <179757861528.3168229.10750741338475253340@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_232346_086284_A88DAA77 
X-CRM114-Status: GOOD (  14.30  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Detlev,

On Fri, Dec 11, 2026 at 09:26:11AM -0500, Detlev Casanova wrote:
>  static void rkvdec_unbind(struct device *dev)
>  {
>  	struct rkvdec_dev *rkvdec = dev_get_drvdata(dev);
> +	int i;
>  
> -	cancel_delayed_work_sync(&rkvdec->main_core->watchdog_work);
> +	for (i = 0; i < rkvdec->core_count; i++)
> +		cancel_delayed_work_sync(&rkvdec->cores[i]->watchdog_work);
>  
>  	rkvdec_v4l2_cleanup(rkvdec);
>  
> -	rkvdec_free_rcb(rkvdec, rkvdec->main_core);
> +	for (i = 0; i < rkvdec->core_count; i++)
> +		rkvdec_free_rcb(rkvdec, rkvdec->cores[i]);
>  
>  	component_unbind_all(dev, NULL);
>  }

One teardown ordering question on rkvdec_unbind() (also present in
patch 4/6 for main_core): cancel_delayed_work_sync() runs before
rkvdec_v4l2_cleanup(rkvdec).

Is anything preventing an already queued or newly scheduled m2m job
from running rkvdec_device_run() -> rkvdec_schedule_watchdog() and
re-arming core->watchdog_work after cancel_delayed_work_sync() returns,
before rkvdec_v4l2_cleanup() stops the V4L2/media side?

Francesco Saverio Pavone recently looked at this ordering on the
single-core driver in v6 [1], splitting rkvdec_v4l2_cleanup() so that
new requests and m2m jobs are stopped/suspended (taking
mdev.req_queue_mutex as well, since video_unregister_device() alone may
not stop already-open media requests from being queued) before
cancelling watchdog_work and disabling the IRQ.

For the IRQ side in multicore: as Weihong Guan noted on Hao Jiang's
single-core IRQ patch [2], the multicore rkvdec_irq_handler() reads
core->curr_ctx rather than v4l2_m2m_get_curr_priv(rkvdec->m2m_dev), so
the single-core reproducer does not directly apply here.  Also,
media-next now passes rkvdec rather than ctx into
variant->ops->irq_handler() so hardware IRQ status is handled even when
there is no active context.  When rebasing v4 onto media-next, it may
be worth checking the synchronization between core IRQs, core->curr_ctx
teardown, and rkvdec_v4l2_cleanup() -> v4l2_m2m_release(), since an
in-flight job completion still reaches rkvdec->m2m_dev via
rkvdec_job_finish().

If this needs tightening in v4, a teardown sequence along the lines of:
  1. stop new V4L2/media requests and wait for / suspend active m2m jobs
  2. cancel watchdog_work across all cores
  3. disable/sync core IRQs (aligned with the media-next IRQ handler
     status-ack behavior)
  4. call v4l2_m2m_release(), free RCBs, and component_unbind_all()
would align the multicore unbind path with the single-core discussion.

[1] https://lore.kernel.org/r/20261208095342.67877-2-pavone.lawyer@gmail.com
[2] https://lore.kernel.org/r/20261212092614.2751849-1-haojiang@stu.pku.edu.cn

(Note: based on code reading only; not tested on Rockchip hardware.)

Regards,
Yaohan Li

