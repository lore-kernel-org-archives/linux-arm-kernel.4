Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07FB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uLSc0qZq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQKf2nUY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zw2ufzOFwgzJn220hhMPAsr0gYpuERXI3qqyKd9qeDI=; b=uLSc0qZqiCorWo
	7lMHpIaYqYozBUG/aeoq9fouKIG9Z+RRe7VZGzMcfYIdeqO4uNvhNPizWTt/SXpc39H4E4o4rUJiC
	Drix/r0HyWdjVbJmYX6TXP7dhxWOJGRia67b9VSM1Ewr1Owx+/NZTKOPRDq50A87Y8blw2i+mzoxP
	QFglbvp6a5yg84XCxRLWYj1xtMA/7rgeT5c3VaAb3dZlpLN1xPIIhSC2ArsAJ6KVnQOcvMBpzcQXD
	mWW6Imhhthlsk8HBB0w0NulZF2cF9EyLE3TyFI9//kdJyTh61putzQEbI8r3VFmAG9A+hYanuBRWk
	13jGaostKEIwFWC0FyAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5pa-00000007bH5-2785;
	Mon, 14 Dec 2026 13:11:06 +0000
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5pY-00000007bGH-1htD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:11:05 +0000
Received: by mail-lf1-x129.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso2326901e87.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:11:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797253862; cv=none;
        d=google.com; s=arc-20260327;
        b=sora7oycfs/uFWJayr3Q1kpQLbQqZFtazpd6ivuQuvPbKrCJCaQuBGrV0RebQZHwKd
         GcGfwpsv+BhsCbpXtzgpJ765PZrSTJWq21h/aDIlWq865BKsUoI0crhrLLPBHusCFOql
         mg3wUSZqUjCk/f6U6FUu6+1r4tpskRxy5EVH34IZ9yQK2O0YcuseIqZ8ac51ZF1lNMJB
         pF/NbFLZP2VeMdJpEFadFSVI/Msi5R4LUmP0v1KI7SrrGKawmPG/8OFCnYtk7tGjzC78
         E7pbMZTyWVkEUCv9EOpN8KzxRbNClemYjj2xYJzbZyxPK0uyVYdvc9U/1KEwoaLNwmf8
         mXiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zw2ufzOFwgzJn220hhMPAsr0gYpuERXI3qqyKd9qeDI=;
        fh=4m4642asdqmXQfTr0hCIwYp6NbHTLNh/k71J9Hnhsy0=;
        b=h1NGcJSvpupmdOC5h1wQ1F8D4RMsOi+NbngDOVehLbhZhpWp9Y/LZm469LFcx0ahmQ
         7KpjycPRg6vgqTVxj2fr7O3PkrRRmNYueye9KmpQ4GXdKbR0TEUfSc81Dr5Pum2n9qBv
         HN/JQjYyYMPhTJBGRrZOotnDPgOSEGPauz+QY4gUCglFPMsnIl3nWieLFdzfhH48tCK1
         rpQNdoY4M+YM77gx9IXoXkByLMS7Zq+foJ1c0RhpKviD5wvMfFMoixJx00tXfyXIgJUZ
         WLizb01hgwTzBVzyTmdJZKpwP8u9z2FVVCaaEDoZ4zFROB1NtoH+cw6tWWISbyFP0Ug+
         oi5Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253862; x=1797858662; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zw2ufzOFwgzJn220hhMPAsr0gYpuERXI3qqyKd9qeDI=;
        b=FQKf2nUYu7BGzr2YnaTMzAP/+OKtAZUP67CAtAwuBON6Ra00DR00gqpeBmgSX+hqae
         4O7iACjWhHs1PWanFCphLjSECrFrUrmtgzz4fDRhh9Rf0TeT8yLESujoKBnMD7LZKdST
         w7PX+jwsiWzxfuW7QxR5KEPgrTx23F9AGiIKEHPDee9nM4tVEVjjdiOVi7/s2yqk+EJJ
         a331uKuDXEEOcWx3PaoE3TJbeoE9z5SB7GSqqcGJ+W9mbs7gKxmGuKsy4fyXLajzKW3o
         ZHKACDueW6MZPL+jm0Xzvh0SRkhVtBXmOI4N/bpfp6VYM1mRAX7HhWVrp021b3ZGfJ7m
         2SzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253862; x=1797858662;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zw2ufzOFwgzJn220hhMPAsr0gYpuERXI3qqyKd9qeDI=;
        b=bztLoBhk3XAF1i/intFz1Xuf3I38285f6jGwo5EsNnGtcbDa3LWmcg0WmNFKmHqOX8
         l8B/Nrh2ZhooYUk0btJCF34zZEmTBLcfgZWpD6von0Wsn3QTinQexvhcnabp5gvxUqrP
         OXmnZzUj5MfX4Gf5miKZSO1x38E3lfnFh899L12C2bbqRBaIFiNtFEKfuPDDa7hZOndH
         04NqXRzqVCfD2E3nJlbkbBulU+Vp1QSri/xZt30yeU3D2O7kDADRUUumqA2XXhXwZYCB
         u7x4O8LjabY9yJXBNjWb9qYi8h1Pp73ksxgZNs+9y/77vxN5TorwCq2yCRfdY8y5BXMo
         +e5Q==
X-Forwarded-Encrypted: i=1; AL+hErHZjPOSSnLhdQvvRn5UxM5QRSsZYlGfCFK5fUcwAINNZ8ABc/4o3tzoES0SfE+x4kqvsjeXsrxH51rBZAdSS5Do@lists.infradead.org
X-Gm-Message-State: AB4q+uGkMgQwi5RhSqKJ4LFrlUGN80PE1VFr+h+F100nLsnRGPo9zEn4
	HbBPXoDv6I8vNtfIvY2ARmoJP+6s1Zy+pTr9GsPV5XyrQiIOo+R0rBZKpYJcaeBtoDGvV6r3GiU
	r6r6NC9w+VEZ6TP0HHxbRwGUP0unCGs8=
X-Gm-Gg: AZFdTZd/Cr00YlZAAnw4RZu7WIYwJ83/6fTpV2UOrh2jUlqxYq2JdSGhCmlpacJVbiZ
	a3A5Gu/NnY3lDfdhOIBGQgvKPlyadoc5u2bmXokf/LY3LgCRe0cwIFmKUe7/wfybVt80+2XhYE8
	pxmExgrQjQvv+ht7bhCiEce9W+9xLy7zrdn58IlXhV2lZ0v8gxv3/oIiOO6EXXj5zAty42Fx+ea
	3aScFpV55e+hgPKGyb2J6pk9hu2L+dDPSoa8TvsfhTNFd7dsdym2gkoPJO7sEHrLdFy7gNYgWkZ
	6N9R+Wq74ZoLeWEukZEznNnbUkoHXqRiMJbnQNizD3jcUmVVgtCGOujHlsdkK6tpNiJe98hkee3
	H2Ra8dwn+FiFVRFEaF+ERmATrTrgUd0w0bDGqKG3dVRuGZr4TCkzpGxc5TtGoLazwOlIRuysLqr
	vIQUV8MSgP688soLMz5ZxMdteAmg==
X-Received: by 2002:a05:6512:124a:b0:5c3:94a3:883c with SMTP id
 2adb3069b0e04-5c51836048bmr1650657e87.4.1797253861539; Mon, 14 Dec 2026
 05:11:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211151831.898287-1-festevam@gmail.com> <20261212084842.1569261-1-peng.fan@oss.nxp.com>
In-Reply-To: <20261212084842.1569261-1-peng.fan@oss.nxp.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 14 Dec 2026 10:10:50 -0300
X-Gm-Features: Aa3M54qA2x0a4PkUjFjLr9u9cVgd_jRVSZkYSpoKZhxi4tSOKCmpGO6Buqq8Yyg
Message-ID: <CAOMZO5Ae==w4TtAEfy97VfuH_p3=VXKO_sgrQCnzMzn1nO-0XQ@mail.gmail.com>
Subject: Re: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock select
 as <1>
To: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: Frank.Li@nxp.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, stefano.r@variscite.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_051104_466755_47D9D833 
X-CRM114-Status: UNSURE (   9.06  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peng,

On Sat, Dec 12, 2026 at 5:52=E2=80=AFAM Peng Fan (OSS) <peng.fan@oss.nxp.co=
m> wrote:

> Per the schematic [1] [2], this board is not using 25Mhz for phy XI/XO.
> unless I checked wrong schematic, otherwise this property and the
> rmii_ref_clk should be dropped. The XI is driven by SOC TX_CLK 125MHz.
>
> Stefano may help confirm.
>
> [1] https://variscite.com/wp-content/uploads/2019/07/Concerto-Board-Schem=
atics-VAR-SOM-6UL.pdf
> [2] https://variscite.com/wp-content/uploads/2017/12/VAR-6ULCustomboard-S=
chematics.pdf
>
> Same to enet2.

That's a valid point. RMII is driven by 50MHz, not 125 MHz, though.

Stefano, please confirm.

Thanks

