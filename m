Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEB6606A685
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 18:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eLxtFOl2;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Wa9oqOyN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:Subject:References:Cc:To:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kD16vW12V0oCot53oiXYTtth6TsBx+IVQvnZq7RYL+0=; b=eLxtFOl2uMWMEr
	fIs9V+8yw+zM/cbpdwhAyMXZLluhmn2847k8Am10cGXTkU0oMmbX0yePogdAk5Wmwl3dacT3TSmZl
	XQc75mY9KxBsLkdC+ZeHZFVNxr6yv+pJEe9xCC7Bcs4Si8yGxBusk3txoVlm4hgYF2zyE35zY6SjU
	elGN85XqYkdVVMEPaxdUPwEb0MEWxHe6iMnZNOI5ijrwv3QOjla4p1HDNLOtT2vp+KdLfaQL9rcX3
	NkD1QQq+F5DXKmR5u48Vv5qG6fzMuVL29n8kXeQFBLcfdMh/PM4hFQ5hx/Yn/nt3yzhnqDp4lDmuo
	66ywx//9Sfnsbdx1iLiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmbe-0000000C2BK-2QAY;
	Wed, 02 Dec 2026 15:50:54 +0000
Received: from mout.web.de ([212.227.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmba-0000000C2AL-1m8Q
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:50:51 +0000
DKIM2-Signature: i=1; m=1; t=1796226648;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:YDW5k5qW6DsbLd4hLwXm1oFW+CI0
   UTfQkJuBiWPUnxJ8F8HmAE3+pekKSkDuMU3QRUkGCc8I+8e4KNqAiJHLKCdakth4/+YURu1Mlvh
   tyAV9z2YLx8rqn3oA7R4+cTinU8P01Ck8NY88nm3JTakUr30NSlsD+JwQir1dyHqxqkHg73kvSb
   c5h4HlpIzPHk7nhB6lwcFsodpa8ey2CiynZ6iWj8qb9B4+c1b7nAzE/B/e+sqjLftYFnBBswmlx
   WlJVDtgS5ZYN81bVDaEfTES5qYeEBsYHM0/wjPmvqxhAHzoexByo7Zi7bc3ZCcEbvzANJf0+Rdu
   hr+xk7ZcA7v+KQ==;
Message-Instance: m=1;
 h=sha256:
   jEGEGInLD3Gdvha4QgRm6lhy2YXGLFPajyiCCkyN6es=:
   owCg+PM7+cPgNFSgbrsa+xFC61xBeHaglucttuU/5GM=,
  sha512:
   ehaNFap2soovMUyI/tWMllnaeRS1wA3jiNdZIJawhUOHBiU2+m/4/kdfknpYPpm3J3rntUUefh1HjZNqYqoOlA==:
   ZzZJcEgc7WKgoNJQCKgNXxDPd0BCpj8AX5RqJk5zh4jB1zYbiun4c6Z1T0/X3Ips0JpmdXCEEHG69mah/K+IUA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796226620; x=1796831420; i=markus.elfring@web.de;
	bh=kD16vW12V0oCot53oiXYTtth6TsBx+IVQvnZq7RYL+0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Wa9oqOyNpqOBBpgBMJd6EX6wCz/KPbXYmVH7j75FzXnrwmMJD3Ix8aGp1bdKapUX
	 xE9+R8rdGMCOzswRItOJ9Y/YnVQ7iHXfVgWwOqOg/o8OS5AwNW5BZ073CTdOG3eqe
	 w9x9P98SZtp3ITpTBULHj6M9eH1vpxPKLwqQCHJfmCfxj/ktWqnWT+u/rkg7iokud
	 Hq58pJrQGpANdhizhZ7Kdm6t4cNdDvMBYU4pXSJZrf6EYjHMSbwBCoo9qtwrCGLyF
	 WoEAV0dP9boP2RFatPlLEKo21pLclpbwSFb0yu5NStutLv22WU3OuRKhXX02bnTbv
	 7tQjBjKN+bghq+oR4Q==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MxpiO-1yPCio11zS-013x8p; Wed, 02
 Dec 2026 16:50:20 +0100
Message-ID: <2b7387bd-d4dc-44d5-bca9-1d881f8073f5@web.de>
Date: Wed, 2 Dec 2026 16:50:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Alexey Romanov <romanov.alexey2000@gmail.com>,
 Jose Nieto <jnieto.alaber@gmail.com>, linux-crypto@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Corentin Labbe <clabbe@baylibre.com>,
 "David S. Miller" <davem@davemloft.net>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>
References: <20261202100714.115460-13-jnieto.alaber@gmail.com>
Subject: Re: [PATCH v15 12/35] crypto: amlogic - Avoid kzalloc in engine
 thread
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261202100714.115460-13-jnieto.alaber@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:n7tK5pM5mBrC8b0Rcil8RUrdeJaHrJJ+2geTH0D572UhZ3YvWed
 wuBpU7thX5Sic+QefOte9JjkWIm+8xVg+b3vC7bsnhuDn2DE+qAnRCRD/e/EMJ+do9AKqbH
 X7DLtEyk58tRFTKvi9l7SYQgc7BqXJmE/Wf9A9sac1HzoDQWJtMxCJw/f2AbABdMxKcsCje
 RBVpcyc+ktaqKDTdyR/Gw==
UI-OutboundReport: notjunk:1;M01:P0:llzmSEUOuNQ=;LPSbTduRfRloN77Y7YAulD7vpVp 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 EotbF+WFQ==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_075050_818460_49C3F2DF 
X-CRM114-Status: UNSURE (   5.82  )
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> It makes no sense to allocate memory via kzalloc, we
> can use static buffer, speedup data processing and
> don't think about kfree() calls.

* Can other word wrapping be nicer?
  https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Documentation/process/submitting-patches.rst?h=v7.4-rc5#n660

* Would an imperative wording approach be preferred for an improved change description?
  https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Documentation/process/submitting-patches.rst?h=v7.4-rc5#n94


Regards,
Markus

