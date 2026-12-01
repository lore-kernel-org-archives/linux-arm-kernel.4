Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9A1606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2izNtap2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=CWSkBZFe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQvWWX62
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:Mime-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=; b=2izNtap2THR4Vy
	RBKHoxS4T5OU1441gdQBSk1fn87tUO2bxLOV+odKtk9SeuSx8WCVeL8n4xSVPoHyyN/ckQCOhJzQm
	t8GIPL4T1p/r6JkJ1hEVwLf4DNb6HCHIx/SH2Bcz2Mrh9vfiMRcJyzv6q7TZGOLGCuXQq2w64E5vm
	fmKPVYgZq/G0odA2A1uGvok1BQ98gIWh0tq9XJqIlL+5tAdISzP9Mi9CL8VN9jo8bfUVRQPCDzh+b
	4M4tbQ0L3FhKG8GhEoIKmFzX7xmljRLYX2MefEk4hUCOkbILEVMM4GM9d+TQC4lvZt86naeYk0Q06
	5RS9akRd2V414MtOMbJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRLY-00000008rlC-0516;
	Tue, 01 Dec 2026 17:08:52 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRLV-00000008rgH-0RLy
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 17:08:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:Mime-Version:
	Content-Type:Sender:Reply-To:Content-ID:Content-Description;
	bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=; b=CWSkBZFeJf/E/j9RfS08nKFv+g
	a0pqK68BVbnk4cTaJHSAEnHS8R3sMp81lY7mI+JKLq7wWYG6LIqfjVjcUDzQ5kb06z+6Tvqn/wZLC
	Esi766O3Do5Uwv32ewAZAsBZpbtJ8q/elTGAgSYp5bI7Gi0OjU0QI/JNJ5PPSbCzytrs/GEfmhD4z
	Lw0ShmWkhRu2CtC8B6g3bpAlmT+fOa9+dVvtbM+QZSBUusjU2Bwd6EpBr7pSH6hn4FMIMRle9qZlQ
	sI7PDYSgdE2hNErW0gAUcQGLJ7oNnYi0cupkVg0ogN8Dyy6U0/SxZicCS6ZEk8pmddZOkchd+6WU7
	fQFAe7qw==;
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRLQ-00000009NCf-49H3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 17:08:48 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso2142443a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 09:08:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144922; x=1796749722; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
        b=WQvWWX62PP0lWxP665pR6FZqv9dkHotq+V2IArZ/JT+rC/G67+LJKUTyhwT+o2IjHq
         lQVPvWCLLCR0Fjpm7EuEsv2s4rcKT6vOKBtHdZZec34tz3l3iBEDcgaXmRYj1ucIY1pB
         4kvas/aM6T2xh32eX/8PFCsl8KrZpQyYwreSLVcWClsGLbKFfVRXPyLT89LrEGi3d1kH
         s6KRjV1PIadRZcwy3PA7vZlkt/kWQAZAcHDV2xGqXksSG9qSeA7pX01SnW7y2XY+6ElH
         S5WcUU+b7/eImchLDat6HVRorCQFaqldBiLUWsKoJ4LYYH7eRrP/MBqut2wsNg9SaRA5
         qyHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144922; x=1796749722;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
        b=PZxCUizjDzRYTrR30yH0SJj7D+G/j4FeIlAXoR0zhefuNC1FIbIB9473VLSxSysJhn
         +Y4YmWXRiTI5a3uUskm21NIMnMu1Yu6h7ccdijkJk1G+GrH6GkBAckMNX/E7idg/pJcB
         hGodx53HEnUx11014azEky4TNXYXW81qImY+sQSS9530Ztwn5fXg3w18zWl2RkK4dEvm
         MgEdzPOKdUNa9+isX987M5+xr6bQwQlyWiof9syI5PApnQQRKCP+jXsVRfo2iPxHNgT9
         QRJrIhcW4HYIIgxVD0/MAjxpXcrdljEp86yq1l9k6f/PyXyClfNFp8kT/1kDZCJGfvuS
         k2Ow==
X-Forwarded-Encrypted: i=1; AL+hErGpLXcHU+Phz0LjzuTaGv1FJswh4DE95EWkI9G+X8nqQKrQ7UhbEKV52x66GxCkC1ZWhfXrZTYbYuNiVbM2FO6C@lists.infradead.org
X-Gm-Message-State: APuU4Z9ySuo2HboWZuyCUKrOk8falkw3ROi9RDQ3BNHisq60H1xfVbl6
	tWI32EQnjbJO7SPRfqgE+Ju0qEwFgUpbbWChwJsmWGdjTEHcxtVBVrw=
X-Gm-Gg: AZFdTZe4oHPSA/GVtuJZEsNTklE2hqXC41lBwopQeHYpRMrT+RN2DRgqqSwewQETjl6
	/dtjWbOY17uIshGDzrjbFjaqZMO+gN3NTkKHcaK6L3m3ox4GtXvMZ2shOPwQRVlkScQoQytsVg4
	B/lzJLeuZWpqUB/VFIUs+zItZObO4CTCoj1fkdKJI9/IFyf2o7Cd1hca04b0yHSrafrUAOQGm19
	zUfm6hV70t4pfmfmrxRgTirgNtaJhpbWg7iHi128eBo/I2KSDbC/F/TJmmtBsfG1SoOGgaRj8EW
	n+36skIX5EM+UqMc+18q50dMCe16bY8uEeOaKbJynWzd0AtQLPOzeyWqd5Va5WBGiFpFGQyz1xT
	7Axs8rHcIk//At61UQy8HbbJyRjs86gSFbqCO27ntGBwdholeUW+CqYZkTLyQyvvQDOaBSwldvD
	/0MFiUeM+VrDbeT9MHi5QBItx9wHGImaz2AgPDIyT3NhKknX5o8dZoRlqJ7BtLa0A/Yro4TgwgM
	fsYkrHs0CyzAw0UTp4vk6VE5n1LUSqbnO46PkY+5CVECMbEqxUhGk1PIGQHYpL14Eeo6H4MJdWp
	8K5g04Jfd49/gKAy/Cpo8YdWrfuCtghpCISAXLyU8hi4xMryTSRV7I8z27NN
X-Received: by 2002:a17:90b:2407:b0:3b5:728d:2d30 with SMTP id 98e67ed59e1d1-3b5728d2f81mr7177799a91.40.1796144921868;
        Tue, 01 Dec 2026 09:08:41 -0800 (PST)
Received: from smtpclient.apple ([2406:3003:2002:639c:cdc7:5dd9:6daf:e8c9])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde797af60dsm18619969a12.29.2026.12.01.09.08.38
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:08:41 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH] interconnect: imx: Hold a device reference for main NoC
 QoS
From: Yige Jiang <yigejiang86@gmail.com>
In-Reply-To: <aw71FFXhTWEVqUm0@SMW015318>
Date: Wed, 2 Dec 2026 01:08:27 +0800
Cc: Georgi Djakov <djakov@kernel.org>,
 Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 linux-pm@vger.kernel.org,
 imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <AD91653C-3173-422A-A77B-6A9A0D4FEBE1@gmail.com>
References: <20261201183829.474c6efd48b8.imx-icc@gmail.com>
 <aw71FFXhTWEVqUm0@SMW015318>
To: Frank Li <Frank.li@oss.nxp.com>
X-Mailer: Apple Mail (2.3864.600.51.1.1)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_170845_085835_E09C857B 
X-CRM114-Status: GOOD (  16.34  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Will send v2, thanks for pointing this out.

Yige

> On Dec 2, 2026, at 12:25=E2=80=AFAM, Frank Li <Frank.li@oss.nxp.com> =
wrote:
>=20
> On Tue, Dec 01, 2026 at 07:22:42PM +0800, Yige Jiang wrote:
>> [You don't often get email from yigejiang86@gmail.com. Learn why this =
is important at https://aka.ms/LearnAboutSenderIdentification ]
>>=20
>> imx_icc_node_destroy() drops the device reference held in qos_dev. =
For
>> nodes found by of_find_device_by_node(), the lookup supplies that
>> reference. For the main NoC node, imx_icc_node_init_qos() stores the
>> provider device without taking a reference. Removing the provider =
then
>> drops a reference belonging to another owner.
>>=20
>> Take a reference to the provider device when assigning it to qos_dev =
so
>> that both paths own the reference released at teardown.
>=20
> Move this after ---, needn't log into commit message.
>=20
> Frank
>=20
>>=20
>> Tool use: Codex helped prepare the commit message and check the diff
>> against the interconnect tree.
>>=20
>> Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
>> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>> ---
>> drivers/interconnect/imx/imx.c | 2 +-
>> 1 file changed, 1 insertion(+), 1 deletion(-)
>>=20
>> diff --git a/drivers/interconnect/imx/imx.c =
b/drivers/interconnect/imx/imx.c
>> index 9511f80cf041..f930a947a622 100644
>> --- a/drivers/interconnect/imx/imx.c
>> +++ b/drivers/interconnect/imx/imx.c
>> @@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct =
icc_provider *provider,
>>        struct platform_device *pdev;
>>=20
>>        if (adj->main_noc) {
>> -               node_data->qos_dev =3D dev;
>> +               node_data->qos_dev =3D get_device(dev);
>>                dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
>>                        node->name, node->id);
>>        } else {
>>=20


