Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5EF606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 22:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZyQ8nvsP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqHYpPfR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bWcsdSS/FfaNEN5p2zErP2jYupmZRR734CPgVvGCr50=; b=ZyQ8nvsPg4yyBUStynwbqo5XF8
	BcxgD0TeR2TwVrT8wbQqBoMGpqvWzfmZRD6I7TELwtNrSA6NdxkKhQ69jcU0H6OZXLjKs8kxDvbZC
	H9xKUrYa97qOiSXh+zNqnzL8+fGq44n6wOybq7ibFbMENFqBqLNafVA/5OKunw4I3RItkHi4/YQQM
	ur0IHKOWHfNMpAWTiR/Gos0jc5JhKgx3x3qFV72VY9IHFvUmzv5drdJ2qoWAueGG9X+DIYbv3qf6m
	yfqeKQYyTRm/ylz/TK74vFle42tJ3ItkwvUdCwR6/lyGhT2dJ/+z0No1ToKBAy7dJNcF10h4EUKB/
	v924Vq0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQn7-00000001H9a-2Lut;
	Sat, 28 Nov 2026 22:21:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQn5-00000001H9U-3aSW
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 22:21:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 57B184308A;
	Sat, 28 Nov 2026 22:21:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795904467;
	b=fyMQi23p1pgzEOkqKWPFFAO/tKoySsyDHTJ0qFxT0rowByvc84Gr0NSyWwka1sKrB0+1
	 mdH31fmgpWS1D+7G6ZKdJMTUbnBXkluwHCT59SRcoi044ZQEJblkaeXwpYHlN+uuejiRy
	 2tuhrh0INYbbYmz+FT+K9ehPFqiPnDtUNrLxCvgg6kkdGEwRp1UiHVlTMAZBJrHvwIsuE
	 nPNcMfjZ60x1TR//xRtIJNkjHJwFLvCrWIY3haPdxj/UvMt8372SAnc2n4nSOjvQ4O5AC
	 uKwrYnr2fyY8Z81P2Ciss2W28nCTAl1miirShHK7QTV0tebsNXB9rVCq9eAxEzfl6WQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795904467;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bWcsdSS/FfaNEN5p2zErP2jYupmZRR734CPgVvGCr50=;
	b=LofOdYjdqY/cIPIyLzAqJeqrLPQ1nB/j0K7YpOR0Ni+70KPC//+s66F0gbVaiyWC+0gp
	 QGoTjp7dBsK9sjLWA600nxa0ywRc6VxSLyeSlesh134qKeiFm5JqcKKsfnuuXf8qNVXKZ
	 89tnF2ZW4WeaHrjhzNgBkBxwauUuehpTRlMp/zv0NJWkPefeCC6atFrXApYcDnmf8GVRe
	 3hRtJlyLCV4ezLiN6pDPPUt9PXUdY270F9AkAgNdaWiSJqI+oVLcO/Cokiwe73GecOIIH
	 C9JxQaiRcyXhkBSr9Y+ypQTRgrCrpb0B5kIqaBX06uul6DIiIeSZA25WO2eBVEgI7Tg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0CCD1F0089B;
	Sat, 28 Nov 2026 22:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904467;
	bh=bWcsdSS/FfaNEN5p2zErP2jYupmZRR734CPgVvGCr50=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=AqHYpPfR9P1AI0pstxphGrM3/rcLzQLNT2vly6wiQMxHspaSaHEOWZqglASFg49Tn
	 q/zCNdr0pQzVLYAhnCUz7Enkxi9OgihGP+pvr6lhktxVlccNItJ2TKuuWzk3PZFC5v
	 TNwJzoCqcqcdwOZo4SG/XEBAwwDiAHXdeUU52ah4LMgwrzyQtEKe83CEN8pfwSdszk
	 2bAzuIGL8uPmm4uPZTfBsg3Gq9vUzBRA2J+sTjKx74qLZwbrztvsPkVcDwzetZE7ha
	 WOTIDWDWFEq9+OPPRmrROHwNABDoyn/LjRf3vR5ryIcSIXaOV0d9Eh6x16l766d/xQ
	 6wH5fBAeu/l5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DE5B4E281;
	Sat, 28 Nov 2026 22:21:06 +0000 (UTC)
From: TAKANO Mitsuhiro via B4 Relay <devnull+takano32.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 22:21:06 +0000
Subject: [PATCH] usb: gadget: aspeed_udc: validate pointers before
 dereferencing in ast_udc_ep_enable()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-b4-aspeed-udc-ep-enable-null-v1-1-26e41e0cd96b@gmail.com>
X-B4-Tracking: v=1; b=H4sIANFTC2sC/yXMQQ7CIBAF0Ks0s3YSwQYbr2JcDPCrGIIExJg0v
 XuxLt/mLVRRAipdhoUKPqGGV+pQh4HcQ9IdHHw36aM2SumJ7chSM+C5ecfIjCQ2glOLkc9mBoz
 IacJIvcgFc/ju/fX2d232Cff+nbSuG7G2meeAAAAA
X-Change-ID: 20261128-b4-aspeed-udc-ep-enable-null-76fee6aa38e4
To: Neal Liu <neal_liu@aspeedtech.com>, Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, linux-aspeed@lists.ozlabs.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795904465; l=2602;
 i=takano32@gmail.com; s=20261128; h=from:subject:message-id;
 bh=hcvHTQ6F2wMbzfbaW5W4RNDZ0gjobLsb675NENMCyVI=;
 b=iZhkV21Yfbx1j7MSGFdvPXTQLi07UpvoM8pSg3LLuRqgXMhIzxERGYTlj6fPzraKlhBB0Eoiz
 abXiQewEZwcCyt9xVmEZ2Ofavc3f0iTdr7GD6k88enkjJIhwCdcwu74
X-Developer-Key: i=takano32@gmail.com; a=ed25519;
 pk=TRagOzwhUH617+mf3t6zOBDec87yxkHafrF76srBcI8=
X-Endpoint-Received: by B4 Relay for takano32@gmail.com/20261128 with
 auth_id=1682
X-Original-From: TAKANO Mitsuhiro <takano32@gmail.com>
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
Reply-To: takano32@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: TAKANO Mitsuhiro <takano32@gmail.com>

In ast_udc_ep_enable(), desc and ep are dereferenced in local variable
initializers (usb_endpoint_maxp(desc), ep->udc, and usb_endpoint_num(desc))
before checking whether _ep or desc is NULL. In addition, the error path
calls EP_DBG(ep, ...), which dereferences ep->udc and ep->ep.name when
AST_EP_DEBUG is enabled.

Check _ep and desc for NULL first, then derive ep, udc, maxpacket, and
epnum. Since _ep is already verified non-NULL, the redundant !ep check
after container_of() is also removed.

Fixes: 055276c13205 ("usb: gadget: add Aspeed ast2600 udc driver")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
Verification: compile-tested on x86_64 with CONFIG_COMPILE_TEST=y and
CONFIG_USB_ASPEED_UDC=m (make W=1 drivers/usb/gadget/udc/aspeed_udc.o;
0 warnings) and checked with scripts/checkpatch.pl --strict. Checked
against linux-next (next-20261127) and lore.kernel.org for duplicates.
Not runtime-tested on Aspeed hardware.

The change and the changelog text were produced with an AI coding
assistant (Gemini) working from the tree; I reviewed the diff and the
reasoning, and I am responsible for the submission.
---
 drivers/usb/gadget/udc/aspeed_udc.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/gadget/udc/aspeed_udc.c b/drivers/usb/gadget/udc/aspeed_udc.c
index 10214232c..38817d99c 100644
--- a/drivers/usb/gadget/udc/aspeed_udc.c
+++ b/drivers/usb/gadget/udc/aspeed_udc.c
@@ -341,16 +341,24 @@ static void ast_udc_stop_activity(struct ast_udc_dev *udc)
 static int ast_udc_ep_enable(struct usb_ep *_ep,
 			     const struct usb_endpoint_descriptor *desc)
 {
-	u16 maxpacket = usb_endpoint_maxp(desc);
-	struct ast_udc_ep *ep = to_ast_ep(_ep);
-	struct ast_udc_dev *udc = ep->udc;
-	u8 epnum = usb_endpoint_num(desc);
+	struct ast_udc_ep *ep;
+	struct ast_udc_dev *udc;
 	unsigned long flags;
 	u32 ep_conf = 0;
+	u16 maxpacket;
+	u8 epnum;
 	u8 dir_in;
 	u8 type;
 
-	if (!_ep || !ep || !desc || desc->bDescriptorType != USB_DT_ENDPOINT ||
+	if (!_ep || !desc)
+		return -EINVAL;
+
+	ep = to_ast_ep(_ep);
+	udc = ep->udc;
+	maxpacket = usb_endpoint_maxp(desc);
+	epnum = usb_endpoint_num(desc);
+
+	if (desc->bDescriptorType != USB_DT_ENDPOINT ||
 	    maxpacket == 0 || maxpacket > ep->ep.maxpacket) {
 		EP_DBG(ep, "Failed, invalid EP enable param\n");
 		return -EINVAL;

---
base-commit: f93eb7cfc4bfa5d46340f360873726e3e77f2365
change-id: 20261128-b4-aspeed-udc-ep-enable-null-76fee6aa38e4

Best regards,
--  
TAKANO Mitsuhiro <takano32@gmail.com>



