Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D7D606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 22:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vn3jccYh;
	dkim=pass (2048-bit key) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=dCmjVBv1;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=RWVYeWwN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iSUKGlMfzARfR+mqH2EtSnAE3HxOmMryoS9qud6BekA=; b=Vn3jccYhSWvWgq
	5gDQgLADzEXTQaqH+b3fhpBcNqPJCIxF3p9CxsOKKGCYdsAbTYtGOqd0XDzrXSTBOzsyTqjfX6ITG
	w/Af37fYFvxMVDj4ikDRd+APNEB53MzZwolhh9BHpS1UCYDKxMNe46xSc4Bb44POFwKYeoWU/famm
	0qNRV4whaVPaDzQnR4r2IqwC/b6qCNpI495NY/CECEUKMKCEVDtCQN9EpJzrJBkr3jliMi+ri1aVa
	lmrUYsVPaTgg8pPDNVew166stQi95DgiY9Ps2CldtEJXUo0pUVhzFfFfr9hhpWQGjqThMWdLoAJjQ
	ba3dpkS1Qkf2Ea/7gq0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQjX-00000001GdU-284a;
	Sat, 28 Nov 2026 22:17:27 +0000
Received: from smtp.forwardemail.net ([121.127.44.73])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQjU-00000001Gcm-1xC0
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 22:17:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=fe-e1b5cab7be; t=1795904242;
 bh=iSUKGlMfzARfR+mqH2EtSnAE3HxOmMryoS9qud6BekA=;
 b=dCmjVBv1WT2I9twf0JR3KGVnFFj78kznsI67W9aKtCytz9P49p17adRC65ntC2FveIuo6Unzb
 wzCksBESU5jIwcyEXEprA1/syoUf1dOS7t2H8UQt0YslUfUf96NLenXiFhNzI9UTcqQcl9SAkVf
 j4gs4kmqlGkBV7h70prlvaTNVO3ullVffaSLQVlcmAta6ZGD5nVudniW7dLcOnSJ73mzz7fuBc0
 vtA+fxgaYEEzRlUpZtfR3b6TJzma3oc4EtMO4KLMnD/wsYci39bV96qHP10Q9fHamnAr3MnM5O3
 jIphP6a4uRbqLfXJYhRBnaujqOFUsmEuaDrI1Yle/AKw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=default; t=1795904242;
 bh=iSUKGlMfzARfR+mqH2EtSnAE3HxOmMryoS9qud6BekA=;
 b=RWVYeWwN/l82mjuMGeC14pTTVf+GqsmdmxW9L9yM466vNELBKwn4hGMyX3b71QFHPcPNuhv4l
 cSWp4Y9WM+BOVNBuyOurZyJ3d0hvVfiZ7lMlk5Mfjhx1fzMAtl0xfkh4K2z1yybU9BB7h+Vc+2S
 LAI/1K8bH+6gvmLLoo069qY=
CFBL-Feedback-ID: 6b0b52f1265b4cf8ece3f835:bc255828cb1d5d1791315c0dff90c22f
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0b52f1265b4cf8ece3f835
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 121.127.44.73
X-Forward-Email-Version: 2.19.39
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Jonas Karlman <jonas@kwiboo.se>
To: Srinivas Kandagatla <srini@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jonas Karlman <jonas@kwiboo.se>
Subject: [PATCH 2/3] nvmem: rockchip-otp: Add support for RK3506
Date: Sat, 28 Nov 2026 22:17:11 +0000
Message-ID: <20261128221713.47445-3-jonas@kwiboo.se>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128221713.47445-1-jonas@kwiboo.se>
References: <20261128221713.47445-1-jonas@kwiboo.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_141724_881834_2231E513 
X-CRM114-Status: GOOD (  10.27  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the OTP controller in RK3506. The OTPC is similar to the
OTP controller in RK3528, except that reading from the last 8 bytes,
offset 120-127, fails ECC on RK3506.

Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
---
 drivers/nvmem/rockchip-otp.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/nvmem/rockchip-otp.c b/drivers/nvmem/rockchip-otp.c
index 7eb834516ab4..3422017d391e 100644
--- a/drivers/nvmem/rockchip-otp.c
+++ b/drivers/nvmem/rockchip-otp.c
@@ -345,6 +345,14 @@ static const char * const rk3528_otp_clocks[] = {
 	"otp", "apb_pclk", "sbpi",
 };
 
+static const struct rockchip_data rk3506_data = {
+	.size = 0x78,
+	.word_size = sizeof(u16),
+	.clks = rk3528_otp_clocks,
+	.num_clks = ARRAY_SIZE(rk3528_otp_clocks),
+	.reg_read = rk3568_otp_read,
+};
+
 static const struct rockchip_data rk3528_data = {
 	.size = 0x80,
 	.word_size = sizeof(u16),
@@ -396,6 +404,10 @@ static const struct of_device_id rockchip_otp_match[] = {
 		.compatible = "rockchip,rk3308-otp",
 		.data = &px30_data,
 	},
+	{
+		.compatible = "rockchip,rk3506-otp",
+		.data = &rk3506_data,
+	},
 	{
 		.compatible = "rockchip,rk3528-otp",
 		.data = &rk3528_data,
-- 
2.56.1


