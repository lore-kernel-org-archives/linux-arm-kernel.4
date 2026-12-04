Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EF7606A691
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=btqEhOC2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00neCh9u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=; b=btqEhOC2w5Cz7m
	T76Koh2RQkjhhgCJ4vueVaTr92LVhCOFk5gQoLCZQRKo07OtLVlSduA8JZqPBm6JFeHnrA/+zfF60
	0y58VyqhsrShLj3cZRIgBrszAedMWwOgGpICMHIu4SldqXmtZM6pSEDker/vINahnDsoVUXtF/btM
	fgo1iqlV/CqvYaK5rQQSScuW3S94c1MzD6ecb3JDk/XuUxaMetwrGakCl0NZsiSC++tHNugZ7GIWM
	HWOc3CYQcW4QkIzs+voGerFPmh+aIOWYQtX6YMTa1ghS1Af7IV241NWx3sYJilmjGrNpLCvzPC0i6
	vsOq84ACskmGuL9FHQTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXx-0000000HYD9-0AoJ;
	Fri, 04 Dec 2026 10:29:45 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXU-0000000HXmx-3EpE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:29:20 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-84a248254f4so511037a34.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380156; x=1796984956; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=00neCh9u5i4uoBCCC94sU4btTLagDi6a/hae9Ic+H0NqIUwAE3gReCewZf5srRS7KB
         Z8iDHHsuGBYYC1RQVB0eqyhSWhf7WYN9ovqn/msLMM5WunLIkTDdG06kUgCMBW6b0r30
         BWoBdVbfyj4KaPtJmxinyb+bAUVGVETCsXGFIoZrUHkfiaoFK/HaT2VRBhmHOtDBf7A7
         /E3xnPVxZrnJxE1hcooNtGe/8xQ/tI+IU4YnJQXu8LhAFjtPOorvnw2+MBhNM5Wah7oj
         ea57KUBgfzKN3Wn8hdGjuxwEyeuteO+F4gQinzP81M0neoV+7LXGk2PiHXrSE1aNjo48
         b2kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380156; x=1796984956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=orT9b66A5RGeCWnZQPLC8Z1npsWZlCQsiBhZ1vMudjs21SAS6dpXF9eVdJQPzN1ljK
         1rrxDbQNPar5PbUjoUCZE2J8R+VkMohvo2xvzSqKEVzGSbszx5OdYBWPd912NuwF2P6j
         LPoNNJ7MZFBgSZvTHI286mPnE43bUTvBv01OlB5zkAeiNpq/nL6AHx3kLgPEZf40vDc6
         TW+2F0tUWxLSRLyZ6wQn8LLfUesDqtKFmmi/bk+66izEHXHNzmRhBxwwoQU0ZbzW0IlD
         Oc85a2AkO2Lg5QNjD8+WOD2X6pe1WzQ2Umbak9cMkDSZsIiBc80fXo7MOu/wwIQ+gV68
         zAZg==
X-Forwarded-Encrypted: i=1; AL+hErF+0g74+LUKg3bfkFhplsXHFXonhJOBdWI8KlZUrm5F/nM0dkSXOuYu2pLtnLaOslcaAUrLkVm1dhGrgZbVs/6p@lists.infradead.org
X-Gm-Message-State: APuU4Z+UGItEAif+TuCFtYvnYnWE6uEgUGPqxSAJjTxSWR5dFQRCR/Fk
	uwM/kZEtFsRpYbRx0P7nxZVEGgjMD/SCu76/wSj6juRQwk8W6QIrgL3P
X-Gm-Gg: AZFdTZe2xEHLlOQPZ3JHKUwMvA33cgKahIJ7KLeA4QUKsagtpPvCZQ63uLjwKhTKrzh
	MA/hKWYZU8TIHRixore0zIdxf8c7RRnaRYEnsX6WN+BQ7sNmfhoS4tWBKRRWAQ45ICNLlo6v7b+
	sAMBVB4xqnwM6qAPCkVxFirO5IRY0LgRscGScLkxqQMNzoGTtMJ7TqzwPspYTCePt8Y21sjNGYr
	5aVL+Rj7BxpmwI6FvpALyeJhB/wPk19CKNJ60DVuUq39hmPWQzT+JN16S27AQLshicPMmtqJxSH
	HSY282pmwS3uGNILxyc1qXXfGGhPN9c+41M8yI6JIyG6njlXVGDwjd3DZ47LOPxpq9d82yApkao
	ZLLpssWRaKzA3ziYFFR3pfcca+P+yDCjP33cvldEA60cSlr5tHbvu++S3yQCHgFxd4raPBe16RA
	x/mWbnYjdQuO9Pmwpbqfi0NQM3GIBOInDe0WfcXfdCx8+J6D2xpzS9j+vivWDr0a9sEk+S6Hjj4
	/fFPWdKZysh21sd5AYIbh+dSq3gr+hWtlQ8fjxHspSvgE1nlLNZvKUGID/SfxEz0vW5bEMTF2hj
	NxbUJaYTTeCsNrN1Ei9f4f7QqUu08kQXw0pKbBQu8xylLe/yTVFX52mon1YjlIBsQTXxNMSBtMz
	xXZlcO5/PJl72m1ncKTszKl/FLAlRYmP7ZAUA+9IxSLgy7BlrWW+1diHfFrFFg5ygkmO/MBkRZl
	2S60O0wl1Yj6EE0IGAugWNOSOdoDGTxsvJtj9VTqAswpX7zte/qKVcFPpCIW/KwpPR272eYonqh
	hU=
X-Received: by 2002:a05:6830:348a:b0:862:c685:84bf with SMTP id 46e09a7af769-863f892762amr1483240a34.4.1796380155767;
        Fri, 04 Dec 2026 02:29:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:52 -0700
Subject: [PATCH v10 07/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-7-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_022916_848182_A9B3757A 
X-CRM114-Status: UNSURE (   9.57  )
X-CRM114-Notice: Please train this message.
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

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0


