Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54229606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 17:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KNus0pUo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXVqMN3y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=; b=KNus0pUoNeBD+M
	UeBtAKWaItfO200IIVBu5BCGLKtu2cIvuIh1PSGT5iCczkZWC5qqXYK16uM4QvmJbepTt/rWXN93/
	hdr78gMsLHnmTt0PpDDm3SLb3PC+7Uht25nxrtQI3zXuyheKcV3+grjxAHCHlyOh6Fbhg0sLNdw4v
	TgYwnXDa9K4PUa8KKHtEc0mEuDL6L0kfBVqhBA7WWu88EiSkySED2fOFG8nbi4eBgMFmixBLIJiwS
	eNy8MV6pp/pcVcqkNG367/xx3N0YbkSjtJulo+VrjV5aYXSdF56WlS8KtaR0qUP/X42X3k7mV8Cre
	Pv6A4ICe9FUk/031N+aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgwK-00000008dP4-0IG3;
	Mon, 21 Dec 2026 17:12:49 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgwG-00000008dOK-1wh2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 17:12:45 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-864d8135184so2763334a34.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 09:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873163; x=1798477963; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
        b=sXVqMN3youiRHS+D1Oh1+SFe4+gURITyb05p6DGrDKVsRN3MvWl7zw3sImefWX0qRR
         jfGLv8fw2Y0GSayNOrLc4hr7wZCak035Vc57gwhKq1LQ2XixSqBR+fesJ1+Kv3F57OHY
         4tr+Vg2SgWWQ3VaB97KyeFnLQXNarGqG8k4lH+ggktOHjzbMa4guL/1pmvgvz37lAI5G
         s10WZzr1IyMyd0TqK2NiYxLAMpKl7xHkWuQgvMfC+UNgDTaMoq1q2UKQa1yk5/ev9QII
         PRJ8p3oNAe1BVvOGDdqV6MT7snjeB5xvvDBID5hXIp2Kf1oQHg7i1AO6nmdH+VPsqjGS
         z50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873163; x=1798477963;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
        b=wXeMHj2ph5pNXNDiLXqF1VxR//AGjX5JoF6EJeeAuR8/DRiQuiNZMoC/QCaSQQsgTy
         mRrnt/cl7rdz/wp/et3o6ncZ3ZKVPlAzCTjmyEkqYtPYNlsm+gxowXNTHCoXb2TxrLtF
         TNX1JDAzNb1vaoHiIxIHMin8Q1qI9nMI3FFl8oNTBRqhPb2iYc25g9z/jcaFk/+Tudvb
         l4h7OY3Sb2OxAPfAEJu1HcQ6+b9SHFvcMVmht1/j9Jlf+1U/tardL97IEnX37p75rmDY
         KFoUVVx6fA3Tsy0EQZK2JqeCaszkYihf5Iv46rf5sAw9PU58hYubaYSt4TNGAyjqp5il
         8eGg==
X-Forwarded-Encrypted: i=1; AL+hErGzZvo6kFGtTQVtfQsRfhWep3TjqGZat9D2oV0MGGdrdU1GpPtbUX8pjY16hNnJ+9fGkmSKtjCQxtc+t9FRVYqq@lists.infradead.org
X-Gm-Message-State: AB4q+uHD+LW5PJ4NB2gscKFgwbUIbGqRSIOP30K6/oc2ocKWOfPQwpxI
	GrGmmLrBL9oTkY7t1+W2lKxFNPKcvgdPkYmKFKt+VD+SnMO+2F2Wj2az
X-Gm-Gg: AZFdTZfjTIwp7ih52CwGrgoAzRUvsQUYy+hicVpRyt7ruTn6ZsJNjedpkauPWPuSb0z
	ziZliVsOdUyOn2HboJM+C1YQLgoG8OezLuUV26w+c6zUQGXP+6nU/IwzjbrkleNveoSOS3UIbio
	hEpekeE+ko4BPicNcKgWsAvsadtwwgH6n0ZdqecI5v/RhuY6mhye8SGMQJMilwwflkRze00D2zm
	xf8qA9WT5THUqCRBguyaAg1YMT9A6ybo/kI8O54tINs35ozTvpcqg8YHVZN+ct66ug1ITpmdk8M
	jI9o1oATZB+W4fZmQargdHlGerHiktgRWh+0LDbis9MSnw9N6gfAjiiAXixVjGK7dw0EinLDuxi
	G71TUGLoM3LU8huUFCZSFQ/uEY3RjUmav3FZ4n2PIx/olU1BGC58j36qP8mN61gtp+ylwthBFql
	/xt3PafNKzRqKscAjH7U/uzJzG4EGu6Nl6eigNmUE2CtaaEfOS8xMVfeDyQkDB2cqAqjA6+Czr1
	7GemMG1B9h0d1+J6a9CIwKL8a0EZIkkQrUxxOopjWAfIxQsHqYxqfWl/ol84DLLE+HK1HZvdm0j
	cb3OrEHA9DVHHAE0/2crrfCR1WQB5jpEyfftY0/vLkoTsPxGob2cRK1Pl2tpUXD4TkiI4ZZOrTG
	lfBdM8Zqxxh0I
X-Received: by 2002:a05:6830:a20c:20b0:862:c62a:aa92 with SMTP id 46e09a7af769-8664ba30c53mr4260407a34.8.1797873163077;
        Mon, 21 Dec 2026 09:12:43 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm4557980a34.18.2026.12.21.09.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:12:42 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tim Michals <tcmichals@gmail.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/7] dt-bindings: remoteproc: Add Allwinner A523 RISC-V remote processor
Date: Mon, 21 Dec 2026 11:12:26 -0600
Message-ID: <20261221171226.2103024-1-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261102-warping-victorious-shrew-7cee1e@quoll>
References: <20261101185735.762559-1-tcmichals@gmail.com> <20261101185735.762559-4-tcmichals@gmail.com> <20261102-warping-victorious-shrew-7cee1e@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091244_530300_77A45474 
X-CRM114-Status: GOOD (  13.02  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 02, 2026 at 11:19:54AM +0100, Krzysztof Kozlowski wrote:
> and here, same comments as for v2.

Yes, v3 did not explain why memory-region can have fewer than three
entries. v4 does.

Which regions are needed depends on how the firmware loaded into the
E906 is built, not on the SoC:

- vram: the virtio vring and buffer pool, a shared-dma-pool. Needed
  only by firmware that uses virtio (rpmsg). The pool can be in DRAM
  or in one of the E906 SRAMs.
- dram: firmware code and data in DRAM. Needed only by firmware linked
  to run from DRAM; firmware linked to the two SRAMs has no DRAM
  sections.
- trace: the trace buffer. Needed only by firmware that has one.

So firmware that runs only from the SRAMs and does not use virtio
needs no memory-region at all. When the property is present, vram is
always first, then dram and trace, in that order. v4 says this in the
binding description, the same way xlnx,zynqmp-r5fss describes its
optional virtio regions. fsl,imx-rproc also has minItems: 1 on
memory-region-names since commit ebb21cc5d1c0 ("dt-bindings:
remoteproc: imx_rproc: Document memory-region-names to avoid implicit
ABI").

The crash interrupt is dropped: the A523 has no line for it.

v4: https://lore.kernel.org/r/20261221165702.2096171-1-tcmichals@gmail.com

Thanks,
Tim

