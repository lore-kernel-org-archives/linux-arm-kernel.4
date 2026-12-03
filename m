Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD83A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UpwtPt6s;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=UctGZWKt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dfT81cqqa1CR7MAWv2GLsXBEL3uYqT29jbFXsp7hvkc=; b=UpwtPt6smGZdsdMKjzN73Xg50r
	EEFBzH+nkSiT6ss6KahwZAiL+HsNC1QddPrE8aMGBxbcRGa5QcFRzBje3TQPQei10zqy0xzYCL75z
	lnfOyqyGMRBnikLYHaWPnfjl0N3q7roJmveLpdffRbAeMSXK8KylFlvZ9kgC2by88IkWvCNP6GJ7S
	DRadWlIw8sr2dWy8qLv4JB4SJP1XD5ikcGI8WfZVLdkHSdJDq1fsdu4ngnLCn7zqjuypXcAFG97WI
	6zsK8YzF5Tr91NKl5dZeDfRIacMeBaOGRW2De9GV8DC7VjG2HnjIZ3lMIJqZrNfTs+Xg5kxd6vjX/
	oCsBo5XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9DX-0000000FDSz-0rLE;
	Thu, 03 Dec 2026 15:59:31 +0000
Received: from out162-62-57-252.mail.qq.com ([162.62.57.252])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9DS-0000000FDQJ-3tY6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:59:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796313560; bh=dfT81cqqa1CR7MAWv2GLsXBEL3uYqT29jbFXsp7hvkc=;
	h=From:To:Cc:Subject:Date;
	b=UctGZWKticukq9zqMKHl0n2+zdCea5xJVr0l8F6Gej0oUWUNgOHGcVGrZfVvwuz2T
	 u9RFNiZbq2hN0kdLnSp7dYGUeRBIgpmrWZ04V5XVqeVD+uWYIUuUri0ztAbvzwzZnp
	 5hxi3J0RR4fusNOlZQFRjzss66PlNiZ7RpBTtn90=
Received: from LAPTOP-5PHCDVGC.localdomain ([112.65.12.123])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id ED21C45C; Thu, 03 Dec 2026 23:59:18 +0800
X-QQ-mid: xmsmtpt1796313558tzxa1xuna
Message-ID: <tencent_0B880578F75BCA0896476FC4FE9F6C6ADF05@qq.com>
X-QQ-XMAILINFO: OOO9dHjlsLs7GvniZS67qDyUKBVoZHnKEr+Qx840rzYtUVTTtBqVNB3vyyT4gH
	 JDNpigQKAQzfbs/kg3w/6DZuZ+nGNyAsv+cvZNYlc1ia77uRMpWa9n78keExse9qWNIwGW4eT/HD
	 81zc+Q9+lvxqCI+I2hKO6lr9ZUvikmQuipT4eMSn2DSAaJa4LpSBNFyrNiRxzf+TxVR/5LC5s2S4
	 Rpk4fReX1NluvBC8HIhzkxArlbDzVBOXeBvYnaLcZoQiRsNC+zfx/v8LrDQlTgNq4l0Gqkb6RI02
	 94SCPI5SJdjm8wA4V0awYo5fJ/C3vmjkvmGjGNpVLwZ9t+7FBIQniUqCxTL+3+VHwcDwsAonklDV
	 /yaew1FWoz2/tDKy3AIb2hdbaWZhPPxoyAACU8jQE9U/vCfMhu5u1AtJn3jaNOA9iIf2G/N4kN+m
	 aO7S6ckUvpLjIthA8zs+jwp8oCRirT5ze9GJVcMQBCIpxnukW9J9z5mwbKGQuG9I8zy3uWDIBNy/
	 JiY8JuHEK6RyfJ8Rogx4pinlEKd1GbWgGWB6TVEJSEeqZ65VUQ8tQmVxk/L2VUd03mP5V98wNfhR
	 6/3Lxxdt9fx1K9Ts/qXi1LWpwOzjzaFUNws+GxF64Ab9UwugAwsjFI/w4Xs1llvU5Ov8oLL8JJ7c
	 P8b5Upo5lcAga4AWJZ2IiW7WRVR19Gmj/3lK6b1PdJKGzLJTlnCVlwq3GqPOjiwqJiCcL4qu0orL
	 FAfdh1DsBVm/uqYYFztT42s1VcNG5NDoEiiqiK+3WWnoJHI13Tk2TP6tSof2zeVwRUfmkrHOPUS2
	 R48KZyoKw8n5WpI5rd4UUXCl6OvoKZMQTKu6eKUNTTClfi6prPFjeJH1KPb/8JxY2PIQqlPxCW19
	 UML1Tx5ElMz0/tZWwP0OtMJIOJsf09EQboHrpcGVZYi7kEEz63bK+D9AkvgIDokuZjL0cBB3LIkH
	 fmjlBnWQQN60OjqaVL9zOnCcyKGifd228uUtAXWmJ+jUVUj3Inwr4Fcy3y/LQcxBlyQgm6Jr9ax5
	 OruK6wG0wL8JGBUmAyqHfI35aag7tj5Efu2VKDEA==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: panyecheng <2287015934@qq.com>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	xuyiguo@xiaomi.com
Subject: [PATCH] firmware: arm_ffa: Bound the buffer in partition_info_get()
Date: Thu,  3 Dec 2026 23:59:17 +0800
X-OQ-MSGID: <20261203155917.946527-1-2287015934@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_075927_581349_96DA70FB 
X-CRM114-Status: GOOD (  13.26  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Give the ffa_info_ops.partition_info_get() callback an explicit buffer
capacity and refuse the copy with -ENOSPC when it is too small.

DEN0077A 6.2.2 has the callee return one partition information
descriptor per partition matching the queried UUID, so a single query
can yield several descriptors. The callback copies them into a caller
supplied buffer:

	memcpy(buffer, pbuf, sizeof(*pbuf) * count);

and until now had no way to know how large that buffer is. A caller
that sizes its buffer for one descriptor is silently corrupted when
more than one partition matches.

There is no in-tree user of this callback yet, but the exported API
cannot be used safely without the bound.

Signed-off-by: panyecheng <2287015934@qq.com>
---
 drivers/firmware/arm_ffa/driver.c | 8 +++++++-
 include/linux/arm_ffa.h           | 3 ++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/arm_ffa/driver.c b/drivers/firmware/arm_ffa/driver.c
index ae8cc3a2ba2e..e5a5c056547a 100644
--- a/drivers/firmware/arm_ffa/driver.c
+++ b/drivers/firmware/arm_ffa/driver.c
@@ -1145,7 +1145,8 @@ static u32 ffa_api_version_get(void)
 }
 
 static int ffa_partition_info_get(const char *uuid_str,
-				  struct ffa_partition_info *buffer)
+				  struct ffa_partition_info *buffer,
+				  int num_partitions)
 {
 	int count;
 	uuid_t uuid;
@@ -1160,6 +1161,11 @@ static int ffa_partition_info_get(const char *uuid_str,
 	if (count <= 0)
 		return -ENOENT;
 
+	if (count > num_partitions) {
+		kfree(pbuf);
+		return -ENOSPC;
+	}
+
 	memcpy(buffer, pbuf, sizeof(*pbuf) * count);
 	kfree(pbuf);
 	return 0;
diff --git a/include/linux/arm_ffa.h b/include/linux/arm_ffa.h
index e71d83ee0aef..57c168d55bfc 100644
--- a/include/linux/arm_ffa.h
+++ b/include/linux/arm_ffa.h
@@ -470,7 +470,8 @@ struct ffa_mem_ops_args {
 struct ffa_info_ops {
 	u32 (*api_version_get)(void);
 	int (*partition_info_get)(const char *uuid_str,
-				  struct ffa_partition_info *buffer);
+				  struct ffa_partition_info *buffer,
+				  int num_partitions);
 };
 
 struct ffa_msg_ops {
-- 
2.43.0


