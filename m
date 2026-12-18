Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12810606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ajuOu+hL;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EUxkNrLM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bdm8RvKmxKqq1er3xcm4JkN+ycthnW7xGvcq7rNQA2Y=; b=ajuOu+hLOu2ZLpCDtlB148A0eK
	8STbVTwRP4w102RnMKqOxaME1DlgYDAUo7gWkgZNobEdf8Z0p8LRxkKX/zDzmQhE3kCulWYAKKvH+
	ytsUgKBXY1UiUFubboRKXq8xsN4MkQfOiDlw7OAq4Fiak6a2WtEnGSY5M4OFFwHivVMrR7oEzePer
	07kbQiyMC3NE9Nt4eHY8MhUk3fZBN4ViCYBlBebFD7dilXWhmYNw2XhMUtB75Oc04GkpkvI37a/bT
	vJzzi9yCZoZxUcGddwmJJlqGvhX4fvwxyQaXpzvtlGnMnl2T4N+FbEKgKV7CWh30prgg59+LcIeLB
	rDPTkmsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaAe-00000002yJa-2X2H;
	Fri, 18 Dec 2026 15:47:00 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaAY-00000002yHj-3e23
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:46:58 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso2930773a12.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 07:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797608813; x=1798213613; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bdm8RvKmxKqq1er3xcm4JkN+ycthnW7xGvcq7rNQA2Y=;
        b=EUxkNrLMphXAC2lLLYz/7DpeY5BRFZdvy2ko7L+LJywhVusGcWpm/YTov7+zbyUwjM
         XkFBuR8xeJDQOt8Rnq9vzCTlOUJ+0hG/eL/7arbgJTAFxHMo+UEuP1v3MtMBsXQBtjf0
         /BRnrw/h+QYvA1GowUmyoy9Fe9DHVzVv4t+AXrNrWiQ7Iv2KPixe6B1skqSFnyN68ODL
         Yc6JNRdXFy2V+Xfoy8Pfn6Jzq++3uLnxxcafozKS3Dt18iTATMJoQvLcHb3AVa3AXmoR
         ZH9XXTbCnHBh1FaUqjjQjHWF92LMNdUuRaOH5e3iO4JBPaDKU4H7T4kl9ZdB/99Okjew
         7+Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608813; x=1798213613;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bdm8RvKmxKqq1er3xcm4JkN+ycthnW7xGvcq7rNQA2Y=;
        b=1DVp51NrGFgtL/ay3ZLwDO1OFbnJgwD6QBv8OwTzWYMJfevsAb+DiYWyLqcxMGoPA4
         VyDNje4tx4EGS645GIXF0GLJ5uMOekqNK/xC+/JiZhcl8YFu9kfUpRbGEl9ytZSXhZH1
         lOXk4Sk5y4O0tk5L4APYQjyxcoY70Q4cFApDwoWDN3K3PimtftMjditkauWRBa8XTIdX
         UVW0hYTLw4R0lXKcFKmNBR/rmNByScZqv7WOSXrRdBPjhcBIPk3mRs341TBa2Nz9a5iE
         gstle9WJPvraXKkjbolMEmXBXRJfxh9Xe9I6Zaj4UL8SgT6/h96sfQslMJCIg4azuBJK
         y3Yw==
X-Forwarded-Encrypted: i=1; AL+hErFuns28eHLub3d+rHCs6BZs5QpxozV4LlZtoeMR35NrDhSc9EoBWgW22R73hX8T3KRxooT/0OXGWsJR182QImDb@lists.infradead.org
X-Gm-Message-State: AB4q+uHxbqgMssssCnnoqP+I8+PNL17XcDcs9m4xUTtLAyFJoIQ+cuZl
	28WBhBT6/h4z1yBH621+A5FwYo7ET03/OtxtFZk81Pcxi9o3MHoNpUVVhMuO2sjGza4=
X-Gm-Gg: AZFdTZc/G78SDTQIJDXiedosuUprPzcHAcK7MKudsxXI+yGfWpi2XpWu+rMENzPAMKt
	FlJHKirk3Q4jgk6S1ay0PVEIp1eXpxMGVB0TSVJZ9dxAuK2twlyz809JHtn39Wb5A5MWF699CEk
	rD9AQpAoOPoqWy5NSTg15ebYKmFoz3MqGbbsa/tQHJTHjNMolvzQj3NlDjk8DWbAk17+KdAvQsK
	T15RCBLshFNkGa+6qUuWEZefMi4I08MOd3NfVtpBLzMIoDzBQR6YW6phqE9BPozY1GoRo6etcuZ
	5mQcFdJZzwle9o+VsYtzh4Lr0FfU+iFSGT4fiGvNxCBf7LBxcmhDxCFwvK2+7g0o7OTXvN0pM0e
	ZBzACNwXYr3d7MiydEtS2z2CnJ20o4TILTr1pgqmJLf+OTLqni8by5v5jUn7MzV/nJ4SWcXPwAw
	7+1mgcikSLdeCPmFrD8I2nHO5jcmYBJ7KNEKMKPsSYX84beW/BEpjSDnvmIoEBiOFl3kkMjgZms
	EHdUYIxGALtiX9nE7IvTm7RbRe5qKXPm0nx22zYvE3dYFG7KVW/vP9cXW9EZRE1Rp0FASDBYoSA
	FpK6mpJGh/FQRZUH0V4DjA8RgdB2OlUEeIXYp9o7hlbPRJsJy/q4xJ0tuQD+czevrns+PSdASaA
	JcpvLyvGQWpv+J6BCK8SRga/4VTHOoukgSZ5ELa0=
X-Received: by 2002:a05:6402:c50a:20b0:6c2:a9a0:a69d with SMTP id 4fb4d7f45d1cf-6ccaf58f7e4mr1342657a12.19.1797608812822;
        Fri, 18 Dec 2026 07:46:52 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4a3a7e36sm1812766a12.8.2026.12.18.07.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:46:51 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 15:46:45 +0000
Subject: [PATCH] MAINTAINERS: add google-soc mailing list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
X-B4-Tracking: v=1; b=H4sIAGRVJWsC/yXMQQqDMBBA0avIrDtgQivGq0gXaTLGETGSiSKId
 29sl2/x/wlCiUmgq05ItLNwXArUowI32iUQsi8GXetGadViiDHMhBIdziwZvTcva7Sxz3qAUq2
 JBj5+x/79t2yfiVy+N3BdX0+gZd5zAAAA
X-Change-ID: 20261218-google-soc-list-dd95a929a40f
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Brian Norris <briannorris@chromium.org>, 
 Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, google-soc@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_074654_926954_AC5C3F9A 
X-CRM114-Status: UNSURE (   8.85  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A dedicated mailing list for Google Tensor SoC development is now
available at google-soc@lists.linux.dev, archived at
https://lore.kernel.org/google-soc.

Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
alongside the existing lists.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 08f70fe7acaa..409e4e1b0fe7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
 M:	Peter Griffin <peter.griffin@linaro.org>
 R:	André Draszik <andre.draszik@linaro.org>
 R:	Tudor Ambarus <tudor.ambarus@linaro.org>
+L:	google-soc@lists.linux.dev
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-google-soc-list-dd95a929a40f

Best regards,
--  
André Draszik <andre.draszik@linaro.org>


