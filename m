Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29118606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 17:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FR+j1+cH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgRuPZC6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IYss//3iNtOXnJg1zZgSnJy/+pSlZz45cTJ/YEJZI2Y=; b=FR+j1+cHJWAwsJ
	sFYAV/a+O4Pzc/qHj+WwDoilw04ozXIL0GBRa292cwZe2U7oZHaJ+WVRDspWufJP7E9fTrR1Hi+T4
	l4tDGrSUX/s3cbU8bkmmg8PZf+XOjCmRr/l+xscJnWwJeuZe83+umrLCSeW92FhmNEjrQ5nMvmCW/
	1tDAlq463TbI/N9weRii2nCjdpLmgZWJNDtl+bGpl/NiPVFjn/RzHQhnyeabfP6MoxGZgueMFLSUj
	pTvMgzCwIyOQV9Ipfy6PY+u+9LJIUWzKJSGD8PGIOUDQACXcPKsE0hCGzaq/pztkl7CA2Hhj5yMuk
	If68NIYn7wMnqgl1lQbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYngi-0000000CIpa-36Y7;
	Wed, 02 Dec 2026 17:00:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYngh-0000000CIpL-3xjD
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 17:00:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5B1964010D;
	Wed,  2 Dec 2026 17:00:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D111F000C1;
	Wed,  2 Dec 2026 17:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230810;
	bh=IYss//3iNtOXnJg1zZgSnJy/+pSlZz45cTJ/YEJZI2Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KgRuPZC6V5AXr7UlIVv9WcVhW+1ahRHwc3Wj8bEHpW10UWbTC/zH8i4bqwEkQ9L6B
	 PHVQ9imG8ABCWr7oJBDv2i7hA4YtyiAEni+CNzv6cZ3PR1+DE/y2CCza91tpTtK75z
	 7XD7FyupUl2ubrhT2o0DbIZLRdKo0dyUKzumaDGQdfGvzpNXxAdvZ7vsC+b0HC5pAC
	 YklZh7UdlRpl+azGD86XWJQUfguRSpmL6Nv3JSL5E7gQyBTG8eEDr8nesu7WVl3tW9
	 8NXF3Gf99zL2/M/l+nUo/C5qZ7rcMbJYWdN2SWhlmX5qMhST+Etok/YAj0pvRCL1dw
	 6AQM9BYJ6sy5Q==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Gregory Clement <gregory.clement@bootlin.com>, 
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
 "Rob Herring (Arm)" <robh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261124-dtbs-marvell-v2-1-663009a769da@kernel.org>
References: <20261124-dtbs-marvell-v2-1-663009a769da@kernel.org>
Subject: Re: (subset) [PATCH v2 1/9] dt-bindings: mfd: Add Marvell
 AP806/CP110 system controller schema
Message-Id: <179623080844.97699.6785988232213812599.b4-ty@b4>
Date: Wed, 02 Dec 2026 17:00:08 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 24 Nov 2026 14:46:34 -0600, Rob Herring (Arm) wrote:
> The Marvell AP806 and CP110 lack specific compatibles. Add a dedicated
> schema for the Marvell AP806 and CP110 system controllers and their
> child devices.

Applied, thanks!

[1/9] dt-bindings: mfd: Add Marvell AP806/CP110 system controller schema
      https://git.kernel.org/lee/mfd/c/4e36685019a6

--
Lee Jones [李琼斯]


