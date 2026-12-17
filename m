Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F867606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Iny4Dp9R;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PAx/GiEf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yIVRabUb00XY9tt8jmUhcGpGCfk+0C4jMPBK7kPmWlM=; b=Iny4Dp9RDDfUdzfOYCByHUrBGc
	hgP9AZJaFulVzDK3zjJiWym1iwdY5Q75+g/aMkSb4uyZoJzWLsrRlD7e9DAobzp43d31JBtV+QFRT
	GXs0kHP6YfeLdrhAIbRLBZzzUCx60F7FUkET6AHpmKAL/HQNffbsX76n0eLf1tywvFLpE650LoIGi
	KZazsiNwjPTW5qJO+oVFx7VcBazBTws7h/ELxvSXgPlpMpHv5I2XODuVsJJi1iEWNRUb+jH8tjij5
	W+Uwc0JRhGh3wqRwAaf91+qYSfxgJcflChzCEgMcEu2bnca0nAtS1D2YwFwdrd8n3b2E/tJhjYJCU
	hSmsdMCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeECT-0000000HKxU-1jHn;
	Thu, 17 Dec 2026 16:19:25 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeECQ-0000000HKwz-3OH3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:19:24 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so522880a12.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 08:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797524362; x=1798129162; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yIVRabUb00XY9tt8jmUhcGpGCfk+0C4jMPBK7kPmWlM=;
        b=PAx/GiEf7Ghd4vK8dCteEOUDEDdaCvjIY5XNWmN9OpiuTMwjA4YUeK+FwNEZd+bIX9
         zc7tgbRaO5zZNF6CoXwFsrdQi16VG1b5Vh9zw2YArKq35ZpnUedz9Y77VBa7tiJrRcyt
         eqOUzJh9oU/QitEziis/peO1gMkkoNdnREnMkWUZ2cM0q+dlCbpdM569eZJ8P7RjOzUE
         xV9c97YsVLl5pyfu0Abe7APPYx2GLpGSLQtK/vA28D8QSjPv01eGrXBAyu30bTAteNza
         +dMg9m7pQgu4m5M044ZoWObn8IEQJ2DCjKN4Wc3H5R3oHHrFlDlG9TjXItmkUHU+wsk+
         bLmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524362; x=1798129162;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yIVRabUb00XY9tt8jmUhcGpGCfk+0C4jMPBK7kPmWlM=;
        b=X+fFAbL7JjyQm5+a7YZE7Ov9/PFVmM4eAYeDsZNtaHwItftujWke7cVb/WWt1oF/EY
         DHSyAoAdWKM/cO7Um9YS1JfVjvTUJZqWkpY4ZNwisrx8Y3DYxuTjJnB9NXt22a8j0D4t
         wB959M1s7OMPWifGSX1gXzNtSMEfUEtKATSlROHOV6ChIYnB2EfTf4rxUYoOVtPZUOO4
         dBqUW4w5Jxfkwd8TPBD4XwtU0x5uY4Q3TZEBLrK9le8OvKckYYj+/nKHgzoIn28DlCag
         J9GkMZEoPjvjwUaNWT5EJy2YJ53onQLA5xViqsiDt3uFCKpAQ3w6qxF5fS9Bj8bx3UoF
         PEAQ==
X-Forwarded-Encrypted: i=1; AL+hErFmrsHZu2WdRysPozPRagzMiaPHypYQ8YFVSXw9HD0vuXrcNjEatRzqHqlorkX5SIjJERtJ4Mwq1uYWRfeGLwys@lists.infradead.org
X-Gm-Message-State: AB4q+uGq9y+KV+B3YC+FzDQbjUcjsUCzqPyoGCD1wi1okF18iZBUjARF
	jpKiA1HA0+oq5bAHKzlcJCGb/A6R7z9pOOGcQQKr6K520CycD5hXryaSz3H8yBCk/0Q=
X-Gm-Gg: AZFdTZdERRZPGfoW7hu0kF3XnfXRXpbYSZi36sP25hyyCGuZR8blyXjhRbfjAFZuSZx
	Qk0YDTVaOno8cLnM6mZ2cdz8ZWxpj0d5aMfBxSTPL3m9QpKwRt/BcW0aaYLM91MZugJxjMB0kCk
	DN08zLNEDO4IoYeDD1XS4Y8qfnKaf8iI6yiXMO5/AmMqNH0EdwFRfWy1tCd+09jzrZYj/9n81V5
	w2aODqQ7Bmfs6cYa4Bu+kT/KB/mlhjWx85g6G7gt1J4kkGmp1nF2daQRZLSsgL4vG7azOLEnDpx
	yD8EyEJeVGCwHT8RXyDWaNykOuiHzkYYtWUbo1S7LSdc1Sa/b/k2th3nHmdDd/QNOV48IoRcoQx
	P762Vbdf0VnofZ8dcxF3r9VOgtfg4WmJN/K2WApk9u+tR/v4KlNahgpdkH1OwzKvt6qNi6ViGWv
	v+QJIRJ/aWz24DwrbkrJPjx91fpSnBVvIBdUHqMw6bVX+mDytHbnOXEH7cLsG5GsWbrySyZ9O3T
	SSpv1N8uRvV82DO9NPrqwJFnE2w95vQFiNLgd7nxcGm2OIz20rgXkOz2dXWFySlZPBmK1wt9S6L
	UxwkGlb/Z7kVUVFFQsnc9qgRKcZ+r1zeFV2lEt48WztnLXf55ve5uA==
X-Received: by 2002:a05:6a20:3c9f:b0:41e:2dc:26b8 with SMTP id adf61e73a8af0-429e95895f0mr2834271637.40.1797524361586;
        Thu, 17 Dec 2026 08:19:21 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6489csm6199294a12.10.2026.12.17.08.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:19:21 -0800 (PST)
Date: Thu, 17 Dec 2026 10:19:18 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Arnaud POULIQUEN <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v24 3/6] remoteproc: Introduce optional release_fw
 operation
Message-ID: <ayQLhkO6dQMQJT60@p14s>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-3-d447103b16aa@foss.st.com>
 <ayFY1I0Ot4Bik0sC@p14s>
 <a7d22663-c96c-45b7-a78a-c24f6adbe818@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a7d22663-c96c-45b7-a78a-c24f6adbe818@foss.st.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_081922_874600_C8F96E4B 
X-CRM114-Status: GOOD (  47.05  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 04:34:49PM +0100, Arnaud POULIQUEN wrote:
> Hello Mathieu,
> 
> On 12/15/26 16:12, Mathieu Poirier wrote:
> > Hi,
> > 
> > I spent a fair amount of time looking at this set.  My comments will be
> > scattered over several patches, starting with this one.
> 
> Thanks for the review! I know this series is complex and has a long history.
> 
> I also keep in mind that you may not have all the context in mind anymore,
> so
> please don’t hesitate to ask if you need a refresher on any of the previous
> discussions or specific points.For you information, as I consider it
> blocking the upstreaming of the
> STM32MP2 platform (i.e update of rproc_stm32.c), it has become one of my
> priorities. Please let me know if you estimate that this series has no
> chance
> of landing in a reasonable time frame. In that case, I would put it on hold
> and focus on STM32MP2 support (mode without remoteproc-tee), and then
> come back on this series.
> 

I am quite aware that I was not part of all the conversation around this set
(and forgotten some too).  As such, you will have to forgive me if you have to
repeat what has been agreed upon before.

From a structural perspective, I think this work is close to maturity.  I just
need to wrap my head around the other comments you provided.

> > 
> > On Fri, Dec 11, 2026 at 02:51:53PM +0100, Arnaud Pouliquen wrote:
> > > The release_fw operation allows releasing remote processor resources
> > > configured during rproc_parse_fw() and rproc_load_segments().
> > > For example, it can release carveouts mapped during these operations.
> > > 
> > > This operation is invoked in the following cases:
> > >   - When an error occurs during remote processor boot.
> > >   - When an error occurs during remote processor recovery start.
> > >   - After stopping the remote processor.
> > > 
> > > This operation is required for the remoteproc_tee implementation following
> > > a stop or upon encountering an error. Since the remoteproc image is loaded
> > > during resource table parsing, multiple failure scenarios may occur prior
> > > to remote processor startup, including issues with resource handling and
> > > carveout allocation.
> > > 
> > > Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> > > 
> > > ---
> > > 
> > > Updates from version 18:
> > > - Rewrite rproc_ops::release_fw documentation
> > > - Improve commit message
> > > 
> > > Updates from version 16:
> > > - Removed the rproc:load_fw() ops introduced in previous version.
> > > - Removed duplicate calls to rproc_release_fw in rproc_fw_boot and rproc_boot.
> > > ---
> > >   drivers/remoteproc/remoteproc_core.c     | 6 ++++++
> > >   drivers/remoteproc/remoteproc_internal.h | 6 ++++++
> > >   include/linux/remoteproc.h               | 5 +++++
> > >   3 files changed, 17 insertions(+)
> > > 
> > > diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> > > index 49ea577cae81..390d68470c7c 100644
> > > --- a/drivers/remoteproc/remoteproc_core.c
> > > +++ b/drivers/remoteproc/remoteproc_core.c
> > > @@ -1869,6 +1869,8 @@ static int rproc_boot_recovery(struct rproc *rproc)
> > >   	/* boot the remote processor up again */
> > >   	ret = rproc_start(rproc, firmware_p);
> > > +	if (ret)
> > > +		rproc_release_fw(rproc);
> > >   	release_firmware(firmware_p);
> > 
> > Releasing the FW image on the secure side should be part of of
> > rproc_resource_cleanup() rather than peppered thoughout the code as it is
> > proposed here.
> 
> rproc_resource_cleanup() is not called by rproc_boot_recovery(). I still
> need
> to call it in this function if an error occurs. For the other cases, it
> should
> be covered by rproc_resource_cleanup().

There is a patch floating on the rproc-linux mailing list that calls
rproc_resource_cleanup() in rproc_boot_recovery() when rproc_start() fails.  I
wasn't too fond of it at first glance but I'm starting to change my mind with
the advent of your usecase.

> 
> Thanks,
> Arnaud
> 
> > 
> > > @@ -2020,6 +2022,8 @@ int rproc_boot(struct rproc *rproc)
> > >   		}
> > >   		ret = rproc_fw_boot(rproc, firmware_p);
> > > +		if (ret)
> > > +			rproc_release_fw(rproc);
> > >   		release_firmware(firmware_p);
> > >   	}
> > > @@ -2072,6 +2076,8 @@ static int __rproc_shutdown(struct rproc *rproc, bool force)
> > >   	rproc_disable_iommu(rproc);
> > > +	rproc_release_fw(rproc);
> > > +
> > >   	/* Free the copy of the resource table */
> > >   	kfree(rproc->cached_table);
> > >   	rproc->cached_table = NULL;
> > > diff --git a/drivers/remoteproc/remoteproc_internal.h b/drivers/remoteproc/remoteproc_internal.h
> > > index d587a3301811..fa6c43c72a4b 100644
> > > --- a/drivers/remoteproc/remoteproc_internal.h
> > > +++ b/drivers/remoteproc/remoteproc_internal.h
> > > @@ -275,4 +275,10 @@ bool rproc_u64_fit_in_size_t(u64 val)
> > >   	return val <= SIZE_MAX;
> > >   }
> > > +static inline void rproc_release_fw(struct rproc *rproc)
> > > +{
> > > +	if (rproc->ops->release_fw)
> > > +		rproc->ops->release_fw(rproc);
> > > +}
> > > +
> > >   #endif /* REMOTEPROC_INTERNAL_H */
> > > diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
> > > index 80488b6077e1..7ecb5754a678 100644
> > > --- a/include/linux/remoteproc.h
> > > +++ b/include/linux/remoteproc.h
> > > @@ -93,6 +93,10 @@ enum rsc_handling_status {
> > >    * @panic:	optional callback to react to system panic, core will delay
> > >    *		panic at least the returned number of milliseconds
> > >    * @coredump:	  collect firmware dump after the subsystem is shutdown
> > > + * @release_fw:	Optional function to release resources allocated during
> > > + *		parse_fw() or load() operations. This function is called after
> > > + *		stopping the remote processor or in case of an error during the
> > > + *		boot or recovery sequence.
> > >    */
> > >   struct rproc_ops {
> > >   	int (*prepare)(struct rproc *rproc);
> > > @@ -118,6 +122,7 @@ struct rproc_ops {
> > >   	u64 (*get_boot_addr)(struct rproc *rproc, const struct firmware *fw);
> > >   	unsigned long (*panic)(struct rproc *rproc);
> > >   	void (*coredump)(struct rproc *rproc);
> > > +	void (*release_fw)(struct rproc *rproc);
> > >   };
> > >   /**
> > > 
> > > -- 
> > > 2.43.0
> > > 
> > 
> 

