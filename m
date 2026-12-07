Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AFD606A326
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ejkoBIm0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0/j2ORM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bGbN09a0fRgbxjlmHxRGXKysswBbKRdc7OgCkadhKRY=; b=ejkoBIm0O2cHs4
	JzQ9U06H/2CyBHtYvOFrMgReHYn65M90gchxX/U/Qr9ExgKR9DWIjitnCaadlMgA6GGg0Z5I4Nfc2
	tSewhWqHlN05dZe0AdX+81YzA8dtAU7t05BhwXp0SNADlvxB5zDsg9xWRL2Ufa9Ui/eT/Irdm7niP
	gAQL1ja62pybpkJS6wFsVXpLyp2mQsXYdmSJEut0WVnzEJMQQhAcuN8QAVv+hbY5J3KVa3gSDK7FN
	m7p9ENnTz2ABSCoOKOJgCM5u+H6Mdoz7dmtlV991Jv/YpWYpprcCrJNvDoWnCbSFb4Suas8ObEYxE
	TJK1fexxExCCGaXlmeiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTAI-00000004nVX-1yAO;
	Mon, 07 Dec 2026 07:29:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTAG-00000004nV6-3kJ0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 07:29:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5A3E061D41;
	Mon,  7 Dec 2026 07:29:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 473121F00A11;
	Mon,  7 Dec 2026 07:29:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628576;
	bh=bGbN09a0fRgbxjlmHxRGXKysswBbKRdc7OgCkadhKRY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=I0/j2ORMb5QGF8guAdIYs5+Db1MzvoPZX+xIool9km7mjrpzJXx7ISmJK7miMBBo0
	 Z4uqELtywl8JuaqJTOyCthPTrM1zilovKBKxTV0tO/INoaLLYZ+74s/c1QPvU8iMHu
	 /wDeKjygDl01U/ugdKtJ+o1qI/Y5It6lUtc9LOVf1JMqNuYudP/JoN1OmRsEP07e4+
	 3rP2jit0RnbXFTXc6ZVzWWUxsk457nPfhmMeVvgFNBQTNEkP1A1pWgtCe9Q04s/VGc
	 yZ01/94GWzUbRmB9Qqt90gr0YZCNjKv4rhkRI1a/UrJbLLFG3LEotY6eua/v7eOksZ
	 GQCYQkhMJXqsw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 4/9] dt-bindings: arm: add Phytium PE2204 platforms
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harry Bit <idleassetsd@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 soc@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204005905.29740-5-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-5-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:29:32 +0100
Message-Id: <179662857238.586375.10355545428175079731.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-04 08:59 +0800, Harry Bit wrote:
> Document the top-level board and SoC compatible strings for Phytium
> PE2204 platforms, starting with the Phytium Pi V2.1 (4 GiB) single-board
> computer.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
>  1 file changed, 24 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

