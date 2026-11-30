Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A5860A3807
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZademvWY;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=m9WFAUHp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2FwQ7tYp01M98Y0OgU+TBc4Z1XWMtFPN/wR4plK8Uq0=; b=ZademvWYCwRM5u
	BNowmePQZ89EJ7nzTCcwcnCFxjXD81EIogv0+/ZJlImPvkjcvtp0JGjisIzD6b7rfOEetXe7R9B1T
	xDSG7hEPS0MTS4AuNIpouze5DiMOvxzfDEb9bhsqQzPOlMOOJpt/Lj5BsfoFN0wBFjCn5yJXzBOxQ
	VjZHmHsiywXW7spmWZuCOqelt4dCUW7BxfrJlpM1m7iOIrbqrNsT9+4BQQJBJs0e9aSNopUepR/dL
	tfnnp6PEBVMmqKPo/cqFcz8Gh492cgNYd4AP7qwoISwb/aYoQFSLw8llVLVZhJlXNOLDRiELRrY7+
	/q/AY+fDeVsfxYNvpjzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69L-00000005cVx-0FMn;
	Mon, 30 Nov 2026 18:30:51 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY68u-00000005cIS-3FX2;
	Mon, 30 Nov 2026 18:30:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063422;
	bh=KordWpiEZxiYMAmfrNJYOUfwvH2vuQktTwBJDFCZU54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=m9WFAUHpFy2L0yhF1cIpCfDC82akEX9IrSCOIRU5HmrCW2xy74nFNN7A1U/IvkvYJ
	 o5Aw2vHWA+5dUjGMb/x0DwvOPlqGB/Gjb4HdiPud/kvgwmlYrEZLBXPXMvYECxEeUN
	 DMJeacMRKmKngSEy0VLtyl+JvkP4ib0W4rfcdQfFhT6IgFBIRm4gV6oZEMjBE/7qZF
	 WxaBDvGNC/QPL7v4saG9M99UgXw54+2vT5lgMlbBxfQJm+du+VGZNgzWc1HSMWxX0K
	 lqPQgu4X/EDmyH0BfarNtnJa6Id0n1enjNCvocTpc989YBitg+OjrwYofZVRjco2fA
	 SPYCJgZg4/Eog==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id F161817E09D8;
	Mon, 30 Nov 2026 19:30:20 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Alex Kazinsky <a.kazinsky@ideco.ru>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: Re: [PATCH v3] media: rkvdec: Handle interrupts without a current context
Date: Mon, 30 Nov 2026 13:29:25 -0500
Message-ID: <179606297687.348956.4377531584519999165.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113102456.4155237-1-a.kazinsky@ideco.ru>
References: <20261113102456.4155237-1-a.kazinsky@ideco.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103027_942205_7C0F5EBA 
X-CRM114-Status: GOOD (  10.01  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 13 Nov 2026 14:24:52 +0400, Alex Kazinsky wrote:
> The watchdog can finish the current job before the threaded IRQ handler
> retrieves its context. In that case, v4l2_m2m_get_curr_priv() returns NULL,
> but the variant IRQ handlers unconditionally dereference ctx->dev.
> 
> Pass only the device pointer to the variant IRQ handlers, so they can
> acknowledge interrupts without accessing the current context. Retrieve
> the context inside rkvdec_job_finish() instead. In the IRQ path, this
> happens only after successfully cancelling the watchdog, while the job
> is still active.
> 
> [...]

Applied, thanks!

[1/1] media: rkvdec: Handle interrupts without a current context
      commit: 16aeaa611a7af47426322dda56ef2ffd53932681

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

