Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AA6606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 07:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gT/egZbd;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=CSQIr8Lb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uvDRd15w4HyskfrpKsgNg+c3jXxjQ8ek/7P5n0uf3FQ=; b=gT/egZbd17wFXv
	ITsOEWf1tZ6cZCZ7qow0VJkSak2iKO9rJ6xuRalHkQwCHxukYqp2Po24B5MatOuRc1aQfPv6kpxqg
	uzdbHf4SvsQhvRYahq7xUxsQMoAmpJDKjla9w7RL2q+pEuUkZcd/Zkrm+vaNpUzuBsbgybQPvtZBs
	kKmszXUiRrBBwClrye2yuO3Tuw4G83V5l7wX1Sz5MpP2WiDKjPQxG5kxuyV7UIxFGMOwJxuYkwJCQ
	vzEx/5JROT0NHRWbquzN+xunWyjG613EpyuPB5H61SsmL1jq/J5dCntRUJnz4PaXRW5T0qAE6xADz
	2f8nPkYo7nd1GxsafUIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSqq-00000001Vxn-0ZGX;
	Fri, 18 Dec 2026 07:58:04 +0000
Received: from mail-244116.protonmail.ch ([109.224.244.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSqH-00000001Vqi-0dUO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 07:57:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797580644; x=1797839844;
	bh=uvDRd15w4HyskfrpKsgNg+c3jXxjQ8ek/7P5n0uf3FQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=CSQIr8LbW2eK8Diji6LOSWE3T8ACdLzftMp3omRN/e1hWI5y3mXoHAlX+mO+vpEgo
	 PBu/jZQXJNN/X40MrNUaNxiVp4denc+jkC2aQf7GBuvxSwGvagItiuspLHuFxoidFj
	 hEqJ/Mn4eDBOMP5w8r/sSsBGFlOQaC9qhEWBT8VqnE443x0qem6jy/g916cPOhNaur
	 hVp1zhByBqzqhiMwH0y3ZvvzzSYqF9v/9KGqwiBvZa/+h91OyQTBz6tJ4tjypyC1YG
	 LLr1PEPZ3Wv/K7i0hqzX18ac0AKGUIDc1XmmdnAgq5bFZzAnFBUm5CWHIZCQTlcA3+
	 GGTavehN04Jzw==
Date: Fri, 18 Dec 2026 07:57:21 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: arm: mediatek: add Motorola Moto Pad 2026 (sycamore)
Message-ID: <I75kzwZMzVfSOzfp5XzKSqP-9s4mPMzqODl_KWrGAw-bv3zpdZziUF7vr6uM_e7c-37Itk3jfY0e7n2-wZORavpaXYQnAQKoxog70xy3tnc=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-1-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-1-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 4e83802816455881ed69186bff2dbf23fdd84609
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_235730_623879_FAB1A2E2 
X-CRM114-Status: UNSURE (   5.51  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>
> Add devicetree binding for the Motorola Moto Pad 2026 (XT2575),
> a MediaTek MT6835 tablet manufactured by Lenovo under the codename
> "sycamore".
>
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman

