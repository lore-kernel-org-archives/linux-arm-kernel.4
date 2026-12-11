Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685A9606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WV5Pbtqa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjW2UFtZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=f0qXyTknp7zllKlRxkB3jAbsc3m1xn2Z4NOaDHqB/JU=; b=WV5PbtqadcgyMq
	DVi+QnRgBckow2FSkt/ybVfJ63F+6LsY9F7n/Q1lk9LHPF5O89jA64N320XCqv/uazNgEMxdAb21e
	DBrSQS4L5vXqjBKx5GGi5Q1axBMOU83tWpJcYh/Qe+ewr+H6226jm46y194L3smGbDtD7wCiLSPXn
	SqBABNRvPOP5Wo1lOHzsZ3n+N4yKk+LyVVDNEizRI+xqjteWq04Bvc6oGmiq9obfrljT3RPjWh0hm
	DTBqTfFziyufSHZLigMA/n2/w2/Z9Kv4kyNJYynUWtkHdaMF4cfhnVMk3J0Tfs14eT/1iL6DlF/Gh
	eeNTrIeo57YaKhzc5nXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4BO-00000001PdD-3m7Z;
	Fri, 11 Dec 2026 17:13:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4BO-00000001Pd1-0QKY;
	Fri, 11 Dec 2026 17:13:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 421D962E2E;
	Fri, 11 Dec 2026 17:13:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 860351F01568;
	Fri, 11 Dec 2026 17:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009201;
	bh=f0qXyTknp7zllKlRxkB3jAbsc3m1xn2Z4NOaDHqB/JU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DjW2UFtZKI0oWA9tEJNgADZQrPLXfygLPOJscFMVWdOWFkubWclsn95meo+7p6Il7
	 PLuAYXgKNtqxDIlqVpVwU1Qz4BOKvj02wFiSYXonnHFMwpuW8XYwjWlQJbAwWPUaEd
	 PO35HDlOSPZ4rfm1HDdsZrRR253qBIpXrh+3JBLvGDvAF6QY9kZtm51WAchj+6GlaM
	 LbNS2a3baEXaxhjB1DZb2AVLj0YEt7flmnE1Y0XC2tQQG5eRy3LhUl1lAREu3z3AGD
	 Kr1n2u+FAKs85nMEW9QBqQMkDleioOgIxQnAqX7A8y7V0tu9GldQfPABwdLulsraKc
	 zTGSWelnUAkBQ==
From: Brian Masney <masneyb@kernel.org>
To: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 florian.fainelli@broadcom.com, rjui@broadcom.com, sbranden@broadcom.com, 
 mturquette@baylibre.com, eric@anholt.net, swarren@wwwdotorg.org, 
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: bcm-kernel-feedback-list@broadcom.com, linux-clk@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 masneyb@kernel.org
In-Reply-To: <20261210130901.211298-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130901.211298-1-liguangshuo@mail.sdu.edu.cn>
Subject: Re: [PATCH v2 0/2] clk: bcm2835: Prevent manual unbind of the
 clock drivers
Message-Id: <179700919288.65042.2202778065163044783.b4-ty@b4>
Date: Fri, 11 Dec 2026 12:13:12 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=872; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=TGLpLHnurJx+u0uwW+nXtteok8S7eRz0aa22kVglNhY=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJl9LXe3tm9ep6z9a7L/pVyxtMvPGiLmrz7UaN6C+dO+
 Ucr9NWedpSyMIhxMciKKbIsyTUqiEhdZXvvjiYLzBxWJpAhDFycAjCRJdsYGd666uyIiWA1NWfQ
 u8PJZvCtTiZrzbxrT8otZywVn1wQ5cDw37+yJtew7+VsDfYgNsVbC37oHFns/WDOkvsK3Nllv9Z
 w8wIA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 21:08:59 +0800, Guangshuo Li wrote:
> clk: bcm2835: Prevent manual unbind of the clock drivers
> 
> Both built-in BCM2835 clock drivers leave clocks registered on unbind.
> Disable manual unbind for both so the clocks retain their register
> mappings and provider data.
> 
> Changes in v2:
>   - Suppress manual unbind in both drivers as suggested by Brian.
>     Managing the OF providers alone would still leave gates registered.
>   - Link to v1: https://lore.kernel.org/linux-clk/20261128-f81b700d6c-u05-0@mail.sdu.edu.cn/
> 
> [...]

Applied, thanks!

[1/2] clk: bcm2835: aux: Disable manual unbind
      https://git.kernel.org/clk/linux/c/c7775de9f51a
[2/2] clk: bcm2835: Disable manual unbind of the CPRMAN driver
      https://git.kernel.org/clk/linux/c/25547fcb3b2d

Best regards,
-- 
Brian Masney <masneyb@kernel.org>


