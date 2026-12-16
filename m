Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2CE606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hcPSs2mu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZhlj9NI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B8nQtNcYmHWf+xOQKYNREjpEOOqDokorvsPQySll2Ro=; b=hcPSs2mugdrmslYXayw/BzvnkG
	dqsVJf4dn3uA5VFMmIuMBJmWuk9vpVaIJ4pvaGMzjx1WEKBSjs0jk/g38hFyoJB66xdqpoc5JlHCC
	n/zLFYbbNouucPu9DNKlrWIb8PAbm888tIs3zv+1hzDgyz8v2fZxMiUndjVEyK2c4UaxeZAhk7buz
	nxDtBHc5Mh8NZDm0olmhUoBiMCgUyFATb0msPSK6s6XH6Ngu4+01TtLgd2rlPLcweOL8QQI4GPvb7
	JDSk0GwCIibMVOyFZYWXYWgRK6fMWkdlYiC/pe5puBs5ZtAyY5p20J9S+EUYnfmrdqobs/AOLJNnn
	dflDU5tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoxF-0000000Dqfr-3JWB;
	Wed, 16 Dec 2026 13:22:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoxE-0000000DqfR-2hsS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:22:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id E87FA43BE1;
	Wed, 16 Dec 2026 13:21:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9E9291F00936;
	Wed, 16 Dec 2026 13:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427319;
	bh=B8nQtNcYmHWf+xOQKYNREjpEOOqDokorvsPQySll2Ro=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nZhlj9NI42FNna8QIB7eGVUiPJyFoLlfGqNhg8bxJCuTrSd2ZX26878I4Hp/I8+83
	 5qV5u9r89OcIls2RtZpHQXr9sS+viMeElWZJ78dMmOy6SASclsLYUIVCybyldesZud
	 b823YXpQw+zq/bZzk/OKSWyV/Th1qm4gWbLe/EtM7NSYmrLq4WGmHX1ZESFbYDTGms
	 ZsTiA4VvOED+7w8Hc2oGhlB2oPLvT8N9YF+sEz/wQpYe0T1CNvi1l3oPAsH9DjNMb3
	 eFVY7wvdKB3VhE9BPl+h9YjEji9LwHciBs3f27EyY4xMK0Lzz+ApUouRcsFNxwsc8y
	 gO95yaWosFsxQ==
Date: Wed, 16 Dec 2026 14:21:55 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Thara Gopinath <thara.gopinath@gmail.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Udit Tiwari <quic_utiwari@quicinc.com>, 
	Md Sadre Alam <mdalam@qti.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Stephan Gerhold <stephan.gerhold@linaro.org>, 
	Bjorn Andersson <andersson@kernel.org>, Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>, 
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Peter Ujfalusi <peter.ujfalusi@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Frank Li <Frank.Li@kernel.org>, Andy Gross <agross@codeaurora.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Vignesh Raghavendra <vigneshr@ti.com>, dmaengine@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Subject: Re: [PATCH v25 03/11] dmaengine: qcom: bam_dma: add support for BAM
 locking
Message-ID: <b26oaf37z3nfb3soenljxbljyybfgw73pr47kd6l7ivgjcpw53@yqjsma4kdb5o>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
 <20261209-qcom-qce-cmd-descr-v25-3-06fa78ed43f7@oss.qualcomm.com>
 <ayGXfVPLFWGWc62s@lizhi-Precision-Tower-5810>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayGXfVPLFWGWc62s@lizhi-Precision-Tower-5810>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:39:41PM -0500, Frank Li wrote:
> On Wed, Dec 09, 2026 at 04:08:35PM +0100, Bartosz Golaszewski wrote:
> > Add support for BAM pipe locking. To that end: when starting DMA on a TX
> > channel (DMA_MEM_TO_DEV) - prepend the existing queue of issued
> > descriptors with an additional "dummy" command descriptor with the LOCK
> > bit set. Once the transaction is done (no more issued descriptors),
> > issue one more dummy descriptor with the UNLOCK bit.
> >
> > We *must* wait until the transaction is signalled as done because we
> > must not perform any writes into config registers while the engine is
> > busy.
> >
> > The dummy writes must be issued into a scratchpad register of the client
> > so provide a mechanism to communicate the right address via slave
> > config.
> >
> > Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
> > [Stephan: came up with the solution to write lock/unlock descriptors
> > directly into the FIFO]
> > Co-developed-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> > Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > ---
> 
> ...
> >
> > +/**
> > + * struct bam_config - BAM DMA peripheral config.
> > + *
> > + * @lock_scratchpad_addr: Peripheral-local register address to use for dummy
> > + *                        write operations when queuing command descriptors
> > + *                        with LOCK/UNLOCK bits set. This is not a system
> > + *                        physical address: BAM command descriptors only
> > + *                        encode a 24-bit address relative to the peripheral.
> > + */
> > +struct bam_config {
> > +	u32 lock_scratchpad_addr;
> > +};
> > +
> 
> Sorry, I don't understand overall picture for this. Do you want to DMA
> write data to lock_scratchpad_addr?
> 
> if that, why not use
> 
> config()
> prep_sg()
> submit()
> config()     //switch FIFO to this lock_scratchpad_addr
> sbumit()
> 
> issue_transfer()
>

Hi Frank!

No, this is the address we put into the command descriptors used to tell
the BAM to take the lock. As the kerneldoc says: we need to do a dummy
write to the QCE registers and this is where we write to. But we need to
transfer that address to the BAM driver. Vinod agreed that the
peripheral config is the best (or rather: least bad) option.

Bart

