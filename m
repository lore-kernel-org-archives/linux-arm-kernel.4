Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0217B606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GZBv6j9C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRFETDCs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uSzoEWcpg6tu6O2lqRhoAgbNBjnGT1ZX+PrgvhdrnH0=; b=GZBv6j9CGoBP3xi5aBmkwYKkFm
	uo6ZZnzkg81YC0SL+FWoqF3+n2KN13XZeQgzb0PisXuKHmybO1012qtE7lGML1w3Mkb5VSM42rsRM
	kcxcQl6e17K0Jgv9lCau5lcDVeLFdFC98yMNeh1QWdSef+fS/KDSM4enq028L5Pe+tONyEJddho7o
	ckpuz8Dmr0BXfo8scTOopFS6S5YULPswIop/smjRE+QrnzYPx8iZq3uM/QDnQTMOENuNqJkqKW0oy
	mlL6tF2pZOhcRExhhah7wF7C/0QlgMU8kNfhf9uef1biFwzU4s3d6CKfR1DeRiDwdBWbgeUN6zPIM
	zuJXV0Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6pG-0000000BXvY-393n;
	Tue, 22 Dec 2026 20:51:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6pE-0000000BXtP-466s;
	Tue, 22 Dec 2026 20:51:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5A2EF40963;
	Tue, 22 Dec 2026 20:51:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972672;
	b=NEp6za0RKZNG+t61LQrmFjIrpPgVo6no4lmTXVF7v1KaOBobc2kLE3fZCm75bXDgeeqx
	 eNiJ6x1GVZmcMABR366hwNx6DgkBktORnEGn8htCnGYunUdKYQ8fZ+UhDNGoZK8qwt3we
	 BAOo+y3ZVzLcqVocO0CBxlAJ3gwmT0xnEVJ5NpMZOBQhlTo5b4VCJbaOv0xKMUYjZvB8K
	 +W2GGsTId9Y8mfaBghEPckMhzk9jF+ap68STDj2sZUQAp1NlzfEQw+Rrms16kKn2bOts6
	 FXDmuRU7BAcoDQNAI/jzDe5blxBBx3rrCWPu7b7KqErrGFnT/xSmWeCTVIpcyMTZyOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972672;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uSzoEWcpg6tu6O2lqRhoAgbNBjnGT1ZX+PrgvhdrnH0=;
	b=3uBCZ+h3jiurWCYotxhjCb1+4tCyQXCGMy1+QrL53w5iOQ884D7p+dgVOKVa7vSeksNc
	 k44lOEdjNnvvEEZ2FsRAp6jq1w0VvTJ0KEq26xR0O30+tMZdMYM0e3mT5rK40c7zDCrkO
	 QTmQfoV3ef5Z0d0p4v1DU6xIYE4RS5h/qPE8q30oq4dsdqeaUNrXeJW7nr5G+TyZ2/m6y
	 +GMdYzo7fdBJWjjZe+TI+nY9jtUBnzvg5zbof9sHWVUFkbCBP7sWVDm8UPNCgcdGj+vB0
	 heLVQEFwIEIaUo3lO4AGe3QnVlA+lCwlJx4dz62RoDvQeC3KlVj5eOjN1NsjlqO3z1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D1E41F000DC;
	Tue, 22 Dec 2026 20:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972672;
	bh=uSzoEWcpg6tu6O2lqRhoAgbNBjnGT1ZX+PrgvhdrnH0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YRFETDCsuS9tyklv0ipgB0zepFSMIe7TO9rVeUEvLxJApmPpadgU5YhMPu8wo0IEm
	 0r0eKzBtMYj/DHjcgFMeTB8V0Epgf9FRh4mkCSPepvPEsn1p9ptsl6n2jRUjEbqwZI
	 UcLtAutrqewqzda+4VhGrmAceUZhwdRdW5sFNrNdLjZVIWb3PTRWndRJQxASIGWEc3
	 zbFnCbHWpLAmAG2bUNjpPekCVio/MRlDYsItZF7dj2g2i4+eBoGxZWfces5qv3rSSQ
	 PL7OGa8wY+KZOrVFp2kxs2C32++ZLPKwhAHgX2iDRfkzEQQTkRRp6VW8l6mxBlYkTU
	 cOhXPe40JF2BA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD67C56AD2;
	Tue, 22 Dec 2026 20:51:10 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:14 +0100
Subject: [PATCH RFT v4 02/13] clk: meson: pll: add support for fractional
 mode enable bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml_pll_clock-v4-2-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
In-Reply-To: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2292;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=otgYA8WBQoepNDAGwJWS5sRk/xJ3JQDXifiip8LBOHg=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWow07I69NLflhLvHrb63W12i5rXFiV14/iov7/upR6
 WvJjbqmHaUsDGJcDLJiiiz9cy1PvLt89MzXPeopMHNYmUCGMHBxCsBE6lwY/rvcuMQ4JeovQ+q2
 z7ulmGfcehwru0cwOVStKdBywh+HtdMZ/vA/YA+P/90093rLo+Vx+39+u8wf+pbxiWhH3vS1Vy6
 13mAAAA==
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: linux-kernel-dev@aliel.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Some Amlogic PLLs require an explicit enable bit to be set when the
fractional divider is used.

Add a new `frac_mode` parameter to `struct meson_clk_pll_data` and
update `meson_clk_pll_set_rate()` to set or clear it depending on
whether the calculated `frac` value is non-zero.

Take frac_mode into account in meson_clk_pll_recalc_rate():
ignore the frac field when frac_mode is present and cleared.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/clk-pll.c | 15 +++++++++++----
 drivers/clk/meson/clk-pll.h |  1 +
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index c7ef84c8a23f..72092e477c69 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -74,13 +74,17 @@ static unsigned long meson_clk_pll_recalc_rate(struct clk_hw *hw,
 {
 	struct clk_regmap *clk = to_clk_regmap(hw);
 	struct meson_clk_pll_data *pll = meson_clk_pll_data(clk);
-	unsigned int m, frac;
+	unsigned int m, frac = 0;
 
 	m = meson_parm_read(clk->map, &pll->m);
 
-	frac = MESON_PARM_APPLICABLE(&pll->frac) ?
-		meson_parm_read(clk->map, &pll->frac) :
-		0;
+	if (MESON_PARM_APPLICABLE(&pll->frac)) {
+		frac = meson_parm_read(clk->map, &pll->frac);
+
+		if (MESON_PARM_APPLICABLE(&pll->frac_mode) &&
+		    !meson_parm_read(clk->map, &pll->frac_mode))
+			frac = 0;
+	}
 
 	return __pll_params_to_rate(parent_rate, m, frac, pll);
 }
@@ -490,6 +494,9 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 	if (MESON_PARM_APPLICABLE(&pll->frac)) {
 		frac = __pll_params_with_frac(rate, parent_rate, m, pll);
 		meson_parm_write(clk->map, &pll->frac, frac);
+
+		if (MESON_PARM_APPLICABLE(&pll->frac_mode))
+			meson_parm_write(clk->map, &pll->frac_mode, !!frac);
 	}
 
 	/* If the pll is stopped, bail out now */
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 1100bd795056..c8ca0a037413 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -24,6 +24,7 @@ struct meson_clk_pll_data {
 	struct parm en;
 	struct parm m;
 	struct parm frac;
+	struct parm frac_mode;
 	struct parm l;
 	struct parm rst;
 	struct parm current_en;

-- 
2.56.1



