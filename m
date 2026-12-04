Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1F7606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JzeZSr5C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWI6r3nt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VQCJkbDqO93ehuqisV9ES5b+0om4H0mY2/O82SgBi4Y=; b=JzeZSr5C8D9GdR
	5g9dGZ0iY+o/sEOayhzK+QMhpyR7Uqvt9lshYQTBGQaKqDYxAVxbRhowtiysEPc3yjOk1kyk7sfdD
	Sl2+XHnoSAtICF49pPocsSxZcziJjiJ2QA8aehQETDYX1ioYnS6jn/oK+9RAkw7aIffEqed3Do4st
	aLY7NYMXJGQBP6E/w4mNkorZ5dI81M7gcXIUkET4bGrtpZY38Klx9VuYy9huHCKFlS/ohoN6CL9eP
	KlCPCmkiLPuADyEA2JBEERhyb5cw0/PHaVR0GDKJMZ2u0K+MZK9E+RdRnwQQJt33jpeM2m9cHVEuu
	jgOtXR3mDhC1Fym2u2gQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWNw-00000000y8Q-0aZ4;
	Fri, 04 Dec 2026 16:43:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWNu-00000000y7W-09dv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:43:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3A6BE61133;
	Fri,  4 Dec 2026 16:43:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B21F11F00934;
	Fri,  4 Dec 2026 16:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796402623;
	bh=VQCJkbDqO93ehuqisV9ES5b+0om4H0mY2/O82SgBi4Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OWI6r3ntD7bF1q4cdoaGIJL7IFsjf9XEP5uBbdefvs5MWKgNv1uV8BWNXuuHKEp3p
	 CvZqAgri5rIkWDrGtk5MAlwPqd53WS3rYDJkgo0W4xPkLywaVJ2BEmB9PuajFQ5zgx
	 3wGJwzzopS+LAULYRDRBN0bIHgF7K97VCAKXFRQemBHQX8UTqHzaJW3MK7PuU351Wa
	 O4DHdz8/6Q8dl8/srtwwC3pvDyZpDyqClnyjXwLC+rMl7cKTUSI8DwOeXR0lKEUxfW
	 8b8y+m48E6DeeoGgI5B9dL/agWV3YBZ12l9ocY7ey0di+SOUdDgHHRjN2Lc0+17nkr
	 owVDJhJtv1/Iw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] spi: airoha: add support for AN7589
From: Mark Brown <broonie@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Ray Liu <ray.liu@airoha.com>, 
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Christian Marangi <ansuelsmth@gmail.com>, devicetree@vger.kernel.org, 
 lei.dong@airoha.com, Linqi.zhang@airoha.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-spi@vger.kernel.org, Rajeev.kumar@airoha.com, upstream@airoha.com, 
 Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
In-Reply-To: <20261202180735.3591430-3-john@phrozen.org>
References: <20261202180735.3591430-1-john@phrozen.org>
 <20261202180735.3591430-3-john@phrozen.org>
Date: Fri, 04 Dec 2026 16:43:38 +0000
Message-Id: <179640261817.164407.8883851733002358066.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=937; i=broonie@kernel.org;
 h=from:subject:message-id; bh=okdR1RKeTx5ECXN+uqVq1Tz5MSIXMUzB16zW0TMlWDk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKF3u6K2iUhJpr7PvVX9Kag8/Fbb1e22ijOuqx47tqGm
 PX5O7dJd5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiRpaMDJfYrjlPW263P+SH
 NX+jSV9Hm0W54F7G5LU/krj33lLV4GX4H3B9fuCr3JAJKbyyLKuXW3iY3lTPSp7AFxbKJ5Auxza
 FFwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The AN7589 NFI takes a 36 bit DMA address: the upper 4 bits go into a
> second register at 0x88. Add match data with the width of the DMA
> address, use it for the DMA mask and write the upper register only on
> the AN7589, so the EN7581 and EN7523 never touch an offset they do not
> document.

> @@ -1073,6 +1106,7 @@ static int airoha_snand_probe(struct platform_device *pdev)
>  
>  	as_ctrl = spi_controller_get_devdata(ctrl);
>  	as_ctrl->dev = dev;
> +	as_ctrl->data = device_get_match_data(dev);

We should really check this...

> @@ -1114,7 +1148,8 @@ static int airoha_snand_probe(struct platform_device *pdev)
>  		}
>  	}
>  
> -	err = dma_set_mask(as_ctrl->dev, DMA_BIT_MASK(32));
> +	err = dma_set_mask(as_ctrl->dev,
> +			   DMA_BIT_MASK(as_ctrl->data->dma_addr_bits));
>  	if (err)
>  		return err;
>  

...because we deference it unconditionally here.

-- 
Mark Brown <broonie@kernel.org>

