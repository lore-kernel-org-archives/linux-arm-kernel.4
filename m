Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0108606A6BA
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 01:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y4nMhYxS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNgeLKlO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IHTdKOfJ44N12/7x3uWXcfz4W4YvTFQpqeS85nJIblU=; b=y4nMhYxSlQonLLO65rD7eIfO1V
	WctWdE7QzvhM5KGXr3724JDS1ZqRmJ4cHdZ1DOpKFrikQyqjWFYzUJ1uloGjSGRM59fuefFSEds89
	rq0X4aMolqPWBWMTOL/75x6VfHZemRzX5oQZb0zl4/LKIertfX4YSdGSS3el3qem8lAOMeWzC9Bir
	WPv+UCzXe84qfB5oglPiZf4oTm2np70ACwIAv0ipnooUDuLFVSz8UJVxiz62sDd5NBGwc/IXoQ0F/
	SdILVRvK4oMuRbqMie66lZYXR9Ql4IXXsV+Renfob6D1XUq0k3wKFQk5wktQaEQqNYKDdQ0OtQCkX
	j8tCTVIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNFy-00000000zXS-1rMt;
	Fri, 18 Dec 2026 01:59:38 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNFw-00000000zWy-0ugg
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 01:59:37 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38a43c0b706so2154072eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 17:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559175; x=1798163975; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IHTdKOfJ44N12/7x3uWXcfz4W4YvTFQpqeS85nJIblU=;
        b=aNgeLKlO9EO8zO+9J+mbBfwG8wzTtKeNfpEal8Gc6zOcHOTt6Y+hNFmukQ35FmjnJl
         AFjNRIoejUHChu4gQqAG1nDU/0PIbqnA1HmV1nf7m5bpFC7JTeoKHhJa12YYtHckFRUF
         UgLRnVw0gfwB6TpK/dEFIXct7t2n0Si4Pl+E3EcRB18ErIZTid2vMhUGGmjFJ67g7/fC
         VRumfKqH0g4wuJW1X4TW7Vg7q8KmnVAx+JByHiJSQMvozzOGUHzozZGVWSox48As4z79
         38mfthW4mY65QTe4UlwEEIgSMdMpTZVB9VFFSEO4c5UbUSyCUdkT1IEid5yGixCXwlF8
         7p1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559175; x=1798163975;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IHTdKOfJ44N12/7x3uWXcfz4W4YvTFQpqeS85nJIblU=;
        b=ev6y+lRC3xV8KmXOdFo0HvsAOXB3HGi54qJc7gViglyhPw9VZxIJc/AEIOC4c3Lbn/
         /lReBY2jD4/0+e7//Py/GA5BWpeeJU9z7WGPMu8hPyuhtJNeLu4MaX18+e+RpmxiDSY2
         lWbEY85wwwwwXyQt9JjaPUNtJjAXA1OD1NMlzz7hhrJe7W7wwYYM3RpS0XEdhEg7VeXK
         yImIs2WOCXzBzlOTxkBhU9zJGdGKu03aX4bq1RXTix3zomHEAJcjlj4A7d8bc8PIfhSB
         zbWffM+LO2G7duDDJggHVS1xBRvCe1nvsHsd92LBZnRr4CwUuU+qqUfDevOTMb6qxrwn
         d9OQ==
X-Forwarded-Encrypted: i=1; AL+hErEyjFYzSdexmKq4xCphlXbDYpnUkplTMOuxzM/g/tos+hmOmRi01EFpzOE5DkzeOemfo4t6T0XkPuvVI8TA0GCc@lists.infradead.org
X-Gm-Message-State: AB4q+uHg5Tj4T4B0jvoN2e/tMIj4w2nMUKvAHzXKrxn0k9ue8KbEhLZO
	SJrmd3f+qKzAPmKzZh/dXLEUYQadHnm4mtn0V/QQ2A5tHs/X0fhietc=
X-Gm-Gg: AZFdTZc3img56cpXKAzFmJZyTsgIwuKROrR5Hd0HHfB7Mf6IOgyMoSvTrF23thPd6SS
	GhjYEPfNF/9BYwRIRwPf3CKcin3oa1EKLo6UuIsoHOYY2ePdnuwasgnowqkyFffJ9e7de2sIvkk
	pX9pVdmTpExyLu4XlDvMSm8vCzQxznShpV1NML5W9lM82eGGQe8fXHi14kd89Ib9bZ7HwJ78WBK
	tcqk5gVbJdRzpY5p5yNXsp2P7gUrbuj6ezkcbGubU2XYY2BodE/fOMoQKAqA3Gno8IMofelCzt+
	qhFHsiJ0HlgAnM5mpzBtPA+po9qabrHbB0LCbjUSJEI0FY/Xdcq1jC0ExA+W3MW/U7TsixFVpFa
	WlOT1wW/wiKBaa7R9AchY7NxNzbAWpbHittSyIu1di8+T6ZAkWZpGKUlZo+wo9PIYV1T3MLTtAf
	tKaUqab30hd1sqnHMFmx33q/6qPldKj13qJulFeV/mceWAvboA31OAkty8uNn5dSzB9CmZme8w9
	20onwJyuTKh3CETyxmFo7eU0qxn0OOcjEvw0PldPIDJHmHz8R+zidm/GK/uVdV2mLqZWNagbCXK
	zSq5B75PfqSGcBymj2gF6dxdaORIZvfaqiwWz2v8hgbiPsztU25VLptesOUWdsBLdC1cKuLgAH3
	C6IyMzHwUKkNi18kyG/Sl8Qs=
X-Received: by 2002:a05:7300:f60b:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38a725a0f93mr4634142eec.6.1797559174687;
        Thu, 17 Dec 2026 17:59:34 -0800 (PST)
Received: from ninhodevil-omarchy ([2804:d45:b02c:7700:d987:2f67:3580:4cec])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm12075926eec.23.2026.12.17.17.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:59:34 -0800 (PST)
From: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: Russell King <linux@armlinux.org.uk>,
	xen-devel@lists.xenproject.org,
	linux-arm-kernel@lists.infradead.org,
	Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
Subject: [PATCH] xen/arm: update reference to Xen DT binding
Date: Thu, 17 Dec 2026 22:59:03 -0300
Message-ID: <20261218015903.54667-1-danielgabrielteodoro17@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_175936_279062_CF5913D9 
X-CRM114-Status: GOOD (  12.25  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 4dbfe5467485 ("dt-bindings: arm: xen: Convert to DT schema")
converted Documentation/devicetree/bindings/arm/xen.txt to xen.yaml,
but missed updating the reference in a comment in
arch/arm/xen/enlighten.c.

Point the comment at the new file.

Signed-off-by: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
---
 arch/arm/xen/enlighten.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/xen/enlighten.c b/arch/arm/xen/enlighten.c
index 25a0ce3b45..0b7b7e3417 100644
--- a/arch/arm/xen/enlighten.c
+++ b/arch/arm/xen/enlighten.c
@@ -251,7 +251,7 @@ static int __init fdt_find_hyper_node(unsigned long node, const char *uname,
 }
 
 /*
- * see Documentation/devicetree/bindings/arm/xen.txt for the
+ * see Documentation/devicetree/bindings/arm/xen.yaml for the
  * documentation of the Xen Device Tree format.
  */
 void __init xen_early_init(void)
-- 
2.56.1


