Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40266606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 06:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CP0UKCEL;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEWOrwCD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r0FuCtVYTw0rr6RhSGz3w4AZ/9DpzXMhABZULCW+PX4=; b=CP0UKCELoJOvrJvE+T+uYP/yTT
	beE46QACq0QRT4wcj5U1xeyGjcdVEXym+WnsCYKdfDmV0e+b4toEQ7NoZ1wvqspnGgZAI2AyRYgKA
	fZ3YO13pS+5dc2KDEhM4gI+s/Gjg1+PTxBXA6LfRRmjWsGZ+jC3IXxQFyTOvyipFOW6G2J9VVVT4s
	apJ0IAtrRDyZbat05TqG1vWJpSsuPBY+gMAFNkK6n0XJO11xII9/Asd0EXg8IvxtKYnY7tR4HPMub
	StJ04T79jWMiWz/QOUJmhHWWPzu/PLgut+PhKPtUKaP3gx5MlYrqoeX/Bi8HPkLnTG+kr+/3IoFzi
	hBv/x5JQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenqJ-00000004CvC-0BSF;
	Sat, 19 Dec 2026 06:22:55 +0000
Received: from mail-pg1-x548.google.com ([2607:f8b0:4864:20::548])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenoz-00000004CRD-1c3e
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 06:21:38 +0000
Received: by mail-pg1-x548.google.com with SMTP id 41be03b00d2f7-cdb86c39250so1899432a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 22:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661291; x=1798266091; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r0FuCtVYTw0rr6RhSGz3w4AZ/9DpzXMhABZULCW+PX4=;
        b=HEWOrwCDGsXIpwvwaCgh+x21O/dtW/cLX3O4bJCp3yD/8KxsvVvhARO2toycS2AMlw
         1YEE9EUPtB8lK7pCQycQBvvKV/FGurX9aixYKlGewxtMnFIMHLkEydjlmvK90+E0zYUR
         tSRosbbRh16HIiUKvreBtcueXheDAFh8lnk7UcQIPnX5rgOrFAua7LsEDFhhf2CicBpL
         JPkeToSlLovz2PINL8byRv8+pTen2WaA1nAPpSrQapAvhkZCmEDhZUq9JcxBJ0NnmhVJ
         tPIqtfTq8tOFg7SKzkedZCHtRAQDpIuZkH93kHPbSArlQGWaUaAjqmGKySE+/6PcNvKA
         Wc9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661291; x=1798266091;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r0FuCtVYTw0rr6RhSGz3w4AZ/9DpzXMhABZULCW+PX4=;
        b=pro5o1cTkL82KuSm1EoedtCUqnsq+YitNTVA9FLfa8tffKl6cjC2TeUU4rpzt2snfl
         +H8PJqR5qwFgFX5P9svDXHf3g+eB+gQW0dPciBalOoAtRny/H2eBmYLk67FXU1oEy8Il
         i8ZkWfzdAHIQbcifsY/LszUNX+nQ1XhWre/eGulFkn8xiTSSAmMB0i+yhCs5RBZuvK9K
         O03QaSbLnm990DEhM+Yi9zbZvTBmvI/7mh03opXq96TdwRAa/ejPnPpe9SLpbimV2Pz3
         jPaB2ErvANpi5fjx65ROupoOYjpINIyFypIH6RfHEK1E2McKxs/1PmgRuSsiGcYMLJnv
         NGNQ==
X-Forwarded-Encrypted: i=1; AL+hErGfZlvFZSUTnOSfce/xSwwXgc/rgUY7ZLl/2XmTNQhb+wyq/cbpF8Y27Th2sCDFG273Y8OdOT715R6gzDUkopsW@lists.infradead.org
X-Gm-Message-State: AB4q+uG1f/PytchRnFCeTNWz9Veb912OEgXQzHJTtrxlGed32aglbLc2
	Jcqm465eOMOLzRBBS+Kmw7bon6bMdo2rS6cdSrVlgrd7NY2d3LZoe9VTRcEkCAb4dAovCoNn26W
	A9u8EcF7TJ2Jxzhft0A==
X-Received: from pgjg19.prod.google.com ([2002:a05:6a02:8153:b0:ce1:69f9:cfae])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:328e:b0:423:ca4:23c1 with SMTP id adf61e73a8af0-42cb6baf0abmr819144637.39.1797661290556;
 Fri, 18 Dec 2026 22:21:30 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:21 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1226; i=rdbabiera@google.com;
 h=from:subject; bh=NNXzPyQIHz3pCcqqLbh/8SuiGCX5It1dGu6MPdaFUVI=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGJ/Li7atbvoy6wQnej/9hvO/2m7wpS6+MdTbpb7p
 xcxSKl7dJSyMIhxMciKKbJwl1ySPhW+14HDqngBzBxWJpAhDFycAjCR4+8ZGfq+xNd3KXJkBvi/
 b6lxLqxvfP/k6vrtQnPOy+yesW1iZDfDX4meW09UIrJ3bm+0EnS+V/pq8teQ4yoOT9ZPmPkz6pP nBU4A
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-14-rdbabiera@google.com>
Subject: [PATCH 5/7] usb: dwc3: gadget: Serialize SUSPHY in exit against the
 soft connect
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_222133_459070_34D88FD7 
X-CRM114-Status: UNSURE (   9.66  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

dwc3_gadget_exit() can set SUSPHY while a concurrent pullup is in the
middle of the soft reset in dwc3_gadget_soft_connect(). A glue that
keeps the usb3 phy out of suspend for the reset then sees it suspend
mid-sequence. On Google Tensor, the next phy register access causes a
fabric timeout.

Take dwc->connect_mutex around the SUSPHY update in dwc3_gadget_exit(),
as the soft connect paths already hold it.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/gadget.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 9164698fffd8..c902e759ab5b 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -5017,7 +5017,12 @@ void dwc3_gadget_exit(struct dwc3 *dwc)
 		return;
 
 	cancel_work_sync(&dwc->err_recovery_work);
+
+	/* Don't set SUSPHY while a concurrent pullup is in soft reset */
+	mutex_lock(&dwc->connect_mutex);
 	dwc3_enable_susphy(dwc, true);
+	mutex_unlock(&dwc->connect_mutex);
+
 	usb_del_gadget(dwc->gadget);
 	dwc3_gadget_free_endpoints(dwc);
 	usb_put_gadget(dwc->gadget);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


