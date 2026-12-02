Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2B5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 00:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=db0Oz0NJ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ki85FAa/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9W+SqybSEz5csQYL5AEi/XR8+5MCVvcJkRnYJKuR5sQ=; b=db0Oz0NJRmbct7stpd8PNfb1Fi
	WwLby9PMt9XE345D5cwEfEap/5JU4xx2bhTYkuylQ+CVMQrY6Q3u42wLrGxGCsCwi+xC0sWBHIrko
	drEdnUmA2uP7Ba2onkgnpBfEjbRN1v9MPJD4AABhxE1w2HkXpApFucHZOCrw1h4aeR9MGrNq+hWKo
	g36IKgACWAnP/y1LmOke0d0vdXVlOorZLfuph/gbVH4c6Py8DLMqhBBhQAEWTqvDKJ9bDYwrIfJF5
	k6Jk1qQsPePK8un5UjbOkznLzv8dd242GnrWHLZHBDom5B1y5JA+nY9BdLIm1yOaSqP2tgNp4YjwY
	QcW7ymdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYY5C-00000009jWr-2BSa;
	Wed, 02 Dec 2026 00:20:26 +0000
Received: from mail-pf1-x445.google.com ([2607:f8b0:4864:20::445])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYY59-00000009jRw-41jN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 00:20:25 +0000
Received: by mail-pf1-x445.google.com with SMTP id d2e1a72fcca58-8a0619b1fe5so10201861b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 16:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170822; x=1796775622; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9W+SqybSEz5csQYL5AEi/XR8+5MCVvcJkRnYJKuR5sQ=;
        b=ki85FAa/6UlCszbxkcZaKyh8rj7eMr8bUV+m2rSWloH+RdLJwkzmiuC1kaoeO7gHup
         20vPL4YAgu8xhExQHIQddxpQi4lRW9/uDwF/19StRgw2iaZzQ3OfYTaH58zMiYveuQI9
         SH6exzRo4NGuEMKwP+R1uSnR1fcjLQKDKHBCTfOabbdj998ap0UXAC9saXEg+V/qtXHw
         hTyVnfS8mc5p9+yt60ZESKeY5s0f9S/FWJAcKglGZDv6RiAfhON/FoVK8/+BLRNa9Aey
         H8BoF1AE4QSvRY2/7Z1zQWOd1Iow9OEGZij9jdTGKsgtRoC9vMlhzX+yhFy81HVQR6zz
         wyBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170822; x=1796775622;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9W+SqybSEz5csQYL5AEi/XR8+5MCVvcJkRnYJKuR5sQ=;
        b=ns+pdYbToa3lH6X/UVor1DF6EUOuVb1SBjEWtAkYtFyQqLe/koIUk+psxusdSfPDic
         SW+j4Q98g2WxaP3n+H27k0ZW+SC/Jb5L5hpZKujf7cnn9ekXPnpFSva6h0/5q3JLyymn
         quJf+VKSEORPRi6HFTlAUOUZz3qCinZmTWtwgv1UZ0D9ya0e3brub8mQhkAbt+kcnbSw
         nQfHCy8wDX1fIOmdveyRrz0Itc5lcFNB1hL798mQ7Eui3gMNfX36NV9Rue61oBdu3wXR
         /RqmXpg2JRiC79AcHue7+yFac8IofpZkvUczmQc68yBLDXps7PHxxO7hc65zMWcdPJFn
         8IVQ==
X-Forwarded-Encrypted: i=1; AL+hErGEfmK5KAqoRr4ej8PiTBHRk54u5WN5J/zUYRzAzttABxs2FhXq/QusCJBWnzG1iRG/J/hstnTLhr7x/o3/gBua@lists.infradead.org
X-Gm-Message-State: APuU4Z/9T0IeSQ43CqT9MUDuxT1SMsDwk9YXf2VFPeEWqBDRvtghrb24
	jAgmHUKkfpL5y5x2NoEZC+pm6JW5ndLUipse5yo0IZy74uhQxes/CANpHqlht+1y3Rt+gFmo5Me
	lFzRzGWOaNtv8d5SyKxPFuwYkTw==
X-Received: from pgby15-n2.prod.google.com ([2002:a05:6a02:650f:20b0:cca:5338:9514])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:3d24:b0:40f:65dd:a24c with SMTP id adf61e73a8af0-40f65dda2e3mr9116193637.50.1796170822183;
 Tue, 01 Dec 2026 16:20:22 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:43 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-9-suseendranb@google.com>
Subject: [RFC PATCH 08/11] nvdimm/ramdax: harden probe checks and select NUMA_KEEP_MEMINFO
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_162024_004303_295555F5 
X-CRM114-Status: GOOD (  19.74  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix three probe and NUMA lookup issues in ramdax:

 - Select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS in Kconfig so
   phys_to_target_node() resolves the target NUMA node instead of
   falling back to the stub in mm/numa.c that assumes node 0 (matching
   DEV_DAX_HMEM and CXL_BUS).
 - Reject resources with size <= LABEL_AREA_SIZE (128 KiB) before
   subtracting LABEL_AREA_SIZE, and skip non-IORESOURCE_MEM platform
   resources.
 - Reject driver_override binds from non-OF platform devices other than
   "e820_pmem" with -ENODEV instead of registering a bus and walking
   legacy e820 PMEM ranges.

Fixes: 43bc0aa19a21 ("nvdimm: allow exposing RAM carveouts as NVDIMM DIMM devices")
Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 drivers/nvdimm/Kconfig  |  1 +
 drivers/nvdimm/ramdax.c | 13 ++++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/nvdimm/Kconfig b/drivers/nvdimm/Kconfig
index 44ab929a1ad5..33d83623bfc0 100644
--- a/drivers/nvdimm/Kconfig
+++ b/drivers/nvdimm/Kconfig
@@ -100,6 +100,7 @@ config OF_PMEM
 config RAMDAX
 	tristate "Support persistent memory interfaces on RAM carveouts"
 	depends on X86_PMEM_LEGACY || OF || COMPILE_TEST
+	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
 	default LIBNVDIMM
 	help
 	  Allows creation of DAX devices on RAM carveouts.
diff --git a/drivers/nvdimm/ramdax.c b/drivers/nvdimm/ramdax.c
index cca470d071eb..4efffc3ee5a0 100644
--- a/drivers/nvdimm/ramdax.c
+++ b/drivers/nvdimm/ramdax.c
@@ -9,7 +9,9 @@
 #include <linux/platform_device.h>
 #include <linux/memory_hotplug.h>
 #include <linux/libnvdimm.h>
+#include <linux/ioport.h>
 #include <linux/module.h>
+#include <linux/string.h>
 #include <linux/numa.h>
 #include <linux/err.h>
 #include <linux/io.h>
@@ -76,6 +78,9 @@ static int ramdax_register_dimm(struct resource *res, void *data)
 	unsigned long flags = 0, cmd_mask = 0;
 	struct ramdax_dimm *dimm;
 
+	if (size <= LABEL_AREA_SIZE)
+		return -EINVAL;
+
 	dimm = devm_kzalloc_obj(dev, *dimm);
 	if (!dimm)
 		return -ENOMEM;
@@ -198,8 +203,12 @@ static int ramdax_probe(struct platform_device *pdev)
 	struct nvdimm_bus *nvdimm_bus;
 	int rc = -ENODEV;
 
-	if (np && !of_match_node(ramdax_of_matches, np))
+	if (np) {
+		if (!of_match_node(ramdax_of_matches, np))
+			return -ENODEV;
+	} else if (strcmp(pdev->name, "e820_pmem") != 0) {
 		return -ENODEV;
+	}
 
 	nd_desc = devm_kzalloc_obj(dev, *nd_desc);
 	if (!nd_desc)
@@ -217,6 +226,8 @@ static int ramdax_probe(struct platform_device *pdev)
 
 	if (np) {
 		for (unsigned int i = 0; i < pdev->num_resources; i++) {
+			if (resource_type(&pdev->resource[i]) != IORESOURCE_MEM)
+				continue;
 			rc = ramdax_register_dimm(&pdev->resource[i], dev);
 			if (rc)
 				break;

