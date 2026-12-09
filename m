Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA71606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SBetrafZ;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KJYcRftI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aBKkOlcvQCOWpBUqxl7ge52Kfu5ZE4cKd5hX7ZiMQEQ=; b=SBetrafZOUf8/8
	6Y6If+VB5Ga3zlbCk4lVIbNyFo1TXbWcoWm6PKadKClJHoxmF+NUE1pSHXOE7wGDXESgN88/zUPi0
	Z6VDhTaR+YkglS4UZFJPDHIfX4PO6/VlSgCyN3L/dIilAihG7QwH/3D3pMLfo5s7zGawCB3XsGKy+
	0+HYO744geqel0zhKGtOVLm408kKqs6ZrEybxZ3USTmN0wTkWbDI5hLLdmEKuDpLB2erb2WHIuo9c
	fNtN2cH/W7GWIa5MHLwI8p4iNdZXV7u9Mggyf84pWk/sG7gHSwYjfQtyd1fCaGjK6lySsUK0DnRMd
	BAjObE5Wis/ZwJFTB91w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKs8-0000000CisE-1dhu;
	Wed, 09 Dec 2026 16:50:28 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKs1-0000000CimZ-47C4;
	Wed, 09 Dec 2026 16:50:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796835019;
	bh=/BdNHLVqJ4xR0Y1FCDA4jbcstmb0wcndin9tHYNQlos=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=KJYcRftIa4VL34y+m4CFiruXUcoDoKASmCNVr9uvoIZD5vn68YQJI5usdsHEpwtmA
	 eEZAnESPUjeanqW56QyPnJ9Hi/s7zC7y89J7dRxH7iXntlUsABwJKvxLMLRKtkCa9X
	 BAa9+K8NyKhAGffgAg9/hrzpWhYZoQjE2KXJ4jZwbwCRLauFkkpiM+gvHnHU7650HM
	 8r2nVkKxJbpt1sl4FmjuumLAlrDVRj/alIuuYyqQE/WNHu/3wwuvJzenvvgKhvddtK
	 lOKTKjUHQFCyklyKNQwHDHnuVAHoLX/lvuNfQCI32Q75P+/itjLMj62PT+TdLSaeqb
	 KJw91/AvXnY8g==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0238F17E0223;
	Wed, 09 Dec 2026 17:50:17 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Wed, 09 Dec 2026 11:50:13 -0500
Subject: [PATCH v7 2/6] docs: media: add documentation for V4L2 driver
 usage metrics
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-v4l2-add-fdinfo-v7-2-ae4a290985b7@collabora.com>
References: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
In-Reply-To: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, kernel@collabora.com, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, 
 Christopher Healy <healych@amazon.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_085022_390375_293F6EE0 
X-CRM114-Status: GOOD (  29.28  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Healy <healych@amazon.com>

Document the V4L2 fdinfo interface for per-file-descriptor usage
metrics exposed by V4L2 drivers via /proc/<pid>/fdinfo/<fd>.

The interface is defined generically for V4L2 drivers, with a set of
mandatory keys ("v4l2-driver", "v4l2-driver-type", "v4l2-client-id"),
always reported by the V4L2 core, that identify the driver, its type
and the client, and per-driver-type sections describing additional
keys. This leaves room to extend the interface to other driver types
(stateful codecs, capture devices, ISPs, ...) later without breaking
existing users.

The initial per-type section targets stateless (request API based)
codec devices, both decoders and encoders. With stateless codecs the
kernel driver explicitly submits each frame to the hardware and
receives a completion interrupt, providing a clean per-job metrics
update.

The specification defines "v4l2-" prefixed keys for per-core engine
utilization time and operating frequency, following the same
conventions as the DRM fdinfo mechanism documented in
drm-usage-stats.rst.

"v4l2-core-usage-cycles-<core_id>" is added as an optional key for HW
cycle counters, when supported.

Also provide ABI documentation, currently as testing.

Signed-off-by: Christopher Healy <healych@amazon.com>
Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 Documentation/ABI/testing/procfs-fdinfo-v4l2       | 205 ++++++++++++++++++++
 .../userspace-api/media/drivers/index.rst          |   1 +
 .../media/drivers/v4l2-usage-metrics.rst           | 214 +++++++++++++++++++++
 3 files changed, 420 insertions(+)

diff --git a/Documentation/ABI/testing/procfs-fdinfo-v4l2 b/Documentation/ABI/testing/procfs-fdinfo-v4l2
new file mode 100644
index 000000000000..b5607a9eeff3
--- /dev/null
+++ b/Documentation/ABI/testing/procfs-fdinfo-v4l2
@@ -0,0 +1,205 @@
+What:		/proc/<pid>/fdinfo/<fd> (V4L2 device file descriptors)
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		Per-file-descriptor usage metrics for V4L2 devices, exposed
+		as a set of ``"key:\tvalue\n"`` lines in the fdinfo file
+		associated with an open /dev/video<N> file descriptor.
+
+		All standardised keys are prefixed with "v4l2-". Driver
+		specific keys are prefixed with "<driver_name>-".
+
+		See Documentation/userspace-api/media/drivers/v4l2-usage-metrics.rst
+		for the full specification.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-driver
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		String. Name of the V4L2 driver backing this file descriptor.
+
+		Format::
+
+		  v4l2-driver:\t<name>\n
+
+		Always provided by the V4L2 core.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-driver-type
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		String. Type of V4L2 device exposed through this file
+		descriptor. Tells userspace which additional type-specific
+		keys to expect.
+
+		Format::
+
+		  v4l2-driver-type:\t<type>\n
+
+		Standard values currently defined:
+		  - "stateless-decoder"
+		  - "stateless-encoder"
+		  - "unknown": the driver does not report its device type,
+		    no type-specific keys are expected
+
+		Additional values will be defined as the interface is
+		extended to other driver types.
+
+		Always provided by the V4L2 core.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-client-id
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		Unsigned integer. Unique value identifying the open file
+		description this file descriptor refers to. Conceptually the
+		value maps 1:1 to the in-kernel struct v4l2_fh instance.
+
+		File descriptors sharing the same open file description (for
+		example after dup(), fork() or passing it over a UNIX socket
+		with SCM_RIGHTS) report the same value, while independent
+		open() calls report different values. The value is globally
+		unique across all V4L2 devices and is never reused.
+
+		Format::
+
+		  v4l2-client-id:\t<uint>\n
+
+		Userspace must use this key to avoid double accounting usage
+		metrics: all file descriptors reporting the same
+		v4l2-client-id refer to the same client, and their metrics
+		must only be counted once.
+
+		Always provided by the V4L2 core.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-core-usage-time-<core_id>
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		Unsigned integer, in nanoseconds. Time the hardware core
+		identified by <core_id> spent busy processing work belonging
+		to this file descriptor, cumulative since the file descriptor
+		was created and monotonically increasing.
+
+		<core_id> must be a non-negative decimal integer (0, 1, 2,
+		...). Strings or other non-numeric identifiers are not
+		allowed.
+
+		Format::
+
+		  v4l2-core-usage-time-<core_id>:\t<uint> ns\n
+
+		Time is measured by the driver, typically from just before
+		the hardware is started to just after the completion
+		interrupt is handled, so it is slightly less precise than a
+		hardware cycle counter but does not require any hardware
+		support.
+
+		Applies to file descriptors whose v4l2-driver-type is
+		stateless-decoder or stateless-encoder.
+
+		Optional.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-core-usage-cycles-<core_id>
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		Unsigned integer. Number of hardware clock cycles the core
+		identified by <core_id> spent busy processing work belonging
+		to this file descriptor, cumulative since the file descriptor
+		was created and monotonically increasing.
+
+		<core_id> must be a non-negative decimal integer.
+
+		Format::
+
+		  v4l2-core-usage-cycles-<core_id>:\t<uint>\n
+
+		More precise than v4l2-core-usage-time-<core_id>, but
+		requires the hardware to expose a cycle counter. Cycles must
+		be counted on the main clock of the core, as reported by
+		v4l2-maxfreq-<core_id>.
+
+		Together with v4l2-maxfreq-<core_id>, userspace can derive
+		the capacity utilization of the core over an interval of
+		delta_t seconds as:
+
+		  delta_cycles / (delta_t * maxfreq)
+
+		This stays correct when the core frequency changes during
+		the interval. Drivers reporting this key must also report
+		v4l2-maxfreq-<core_id>.
+
+		This key is only reported once the counter is non-zero, so
+		it is absent until the core has completed work for this file
+		descriptor, even on hardware that supports cycle counting.
+		When the key is absent from a sample but present in a later
+		one, userspace must consider its value to be 0 in the
+		earlier sample. When the key is absent from the latest
+		sample, userspace should fall back to
+		v4l2-core-usage-time-<core_id>.
+
+		Applies to file descriptors whose v4l2-driver-type is
+		stateless-decoder or stateless-encoder.
+
+		Optional.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-maxfreq-<core_id>
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		Unsigned integer, in Hz. Maximum operating frequency of the
+		main clock of the core identified by <core_id>.
+
+		<core_id> must be a non-negative decimal integer.
+
+		Format::
+
+		  v4l2-maxfreq-<core_id>:\t<uint> Hz\n
+
+		A core may have several clocks associated with it, but only
+		the one that actually clocks the hardware processing engine
+		of the core (its "main clock") is reported.
+
+		This is the reference capacity of the core when computing
+		utilization from v4l2-core-usage-cycles-<core_id>.
+
+		Applies to file descriptors whose v4l2-driver-type is
+		stateless-decoder or stateless-encoder.
+
+		Optional, but mandatory when v4l2-core-usage-cycles-<core_id>
+		is reported.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-curfreq-<core_id>
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		Unsigned integer, in Hz. Current operating frequency of the
+		main clock of the core identified by <core_id>.
+
+		<core_id> must be a non-negative decimal integer.
+
+		Format::
+
+		  v4l2-curfreq-<core_id>:\t<uint> Hz\n
+
+		This is an instantaneous value, sampled when the fdinfo file
+		is read. With dynamic frequency scaling, it may differ from
+		the frequency the core was running at while processing jobs,
+		so it must not be combined with
+		v4l2-core-usage-cycles-<core_id> or
+		v4l2-core-usage-time-<core_id> deltas to compute
+		utilization. Informational only.
+
+		Applies to file descriptors whose v4l2-driver-type is
+		stateless-decoder or stateless-encoder.
+
+		Optional.
diff --git a/Documentation/userspace-api/media/drivers/index.rst b/Documentation/userspace-api/media/drivers/index.rst
index 8d2c489b8453..75fc96a888de 100644
--- a/Documentation/userspace-api/media/drivers/index.rst
+++ b/Documentation/userspace-api/media/drivers/index.rst
@@ -39,4 +39,5 @@ For more details see the file COPYING in the source distribution of Linux.
 	omap3isp-uapi
 	thp7312
 	uvcvideo
+	v4l2-usage-metrics
 	vgxy61
diff --git a/Documentation/userspace-api/media/drivers/v4l2-usage-metrics.rst b/Documentation/userspace-api/media/drivers/v4l2-usage-metrics.rst
new file mode 100644
index 000000000000..ca618791920c
--- /dev/null
+++ b/Documentation/userspace-api/media/drivers/v4l2-usage-metrics.rst
@@ -0,0 +1,214 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _v4l2-usage-metrics:
+
+==========================
+V4L2 client usage metrics
+==========================
+
+V4L2 drivers can optionally expose per-file-descriptor usage metrics via
+``/proc/<pid>/fdinfo/<fd>``. This is analogous to the DRM fdinfo mechanism
+documented in Documentation/gpu/drm-usage-stats.rst, but uses the ``v4l2-``
+key prefix for V4L2 devices.
+
+The interface is generic to V4L2: any driver type (stateless or stateful
+codecs, capture devices, ISPs, converters, ...) may implement it and provide
+the metrics relevant to its hardware. This document defines a common set of
+mandatory keys that identify the driver and the kind of device, plus per
+driver-type sections describing additional keys.
+
+The initial set of type-specific keys documented here targets stateless
+(request API based) codec devices, both decoders and encoders. With
+stateless codecs, the kernel driver explicitly submits each frame to the
+hardware and receives a completion interrupt, providing a clean per-job
+boundary that can be attributed to the submitting file descriptor. Other
+device types (stateful codecs, capture devices, ISPs, ...) can be added
+later with their own set of type-specific keys.
+
+Implementation
+==============
+
+The V4L2 core provides the plumbing and always reports the mandatory keys.
+Drivers call ``v4l2_fh_metrics_init()`` when opening a file handle to set
+their ``v4l2-driver-type`` and enable per-core usage counters, and may
+implement the ``show_fdinfo`` callback in ``struct v4l2_file_operations`` to
+report additional keys. The core wires it into the kernel
+``struct file_operations`` so that ``/proc/<pid>/fdinfo/<fd>`` output
+includes the driver-provided keys.
+
+File format specification
+=========================
+
+- File shall contain one key value pair per one line of text.
+- Each key pair shall be formatted as ``<key>:\t<value>\n``.
+- All standardised keys shall be prefixed with ``v4l2-``.
+- Driver-specific keys shall be prefixed with ``driver_name-``.
+
+Values use the following types:
+
+- ``<uint>``: unsigned decimal integer of up to 64 bits, without sign.
+- ``<valstr>``: string extending to the end of the line. It may contain
+  spaces, but no tab or newline characters.
+
+When a unit follows a value (``ns`` or ``Hz``), it is separated from the
+value by a single space.
+
+Mandatory keys
+==============
+
+The following keys are exposed for every V4L2 device file descriptor,
+regardless of the device type. They are always provided by the V4L2 core.
+
+- v4l2-driver: <valstr>
+
+  String shall contain the name of the V4L2 driver.
+
+- v4l2-driver-type: <valstr>
+
+  String shall identify the type of V4L2 device exposed through this file
+  descriptor. This key tells userspace which additional type-specific keys
+  to expect. Standard values currently defined are ``stateless-decoder``
+  and ``stateless-encoder``. Additional values will be defined as this
+  interface is extended to other driver types. Drivers that do not report
+  their device type use ``unknown``, and no type-specific keys are expected.
+
+- v4l2-client-id: <uint>
+
+  Unique value identifying the open file description this file descriptor
+  refers to. Conceptually the value maps 1:1 to the in-kernel
+  ``struct v4l2_fh`` instance. File descriptors sharing the same open file
+  description (for example after ``dup()``, ``fork()`` or passing it over a
+  UNIX socket with ``SCM_RIGHTS``) report the same value, while independent
+  ``open()`` calls report different values.
+
+  The value is globally unique across all V4L2 devices and is never reused.
+
+  Userspace must use this key to avoid double accounting usage metrics: all
+  file descriptors reporting the same ``v4l2-client-id`` refer to the same
+  client, and their metrics must only be counted once.
+
+Stateless codec keys
+====================
+
+The keys described in this section apply to file descriptors whose
+``v4l2-driver-type`` is ``stateless-decoder`` or ``stateless-encoder``.
+
+A stateless codec may be composed of one or more independent hardware
+cores. Per-core metrics are reported using keys suffixed with a
+``<core_id>`` identifier, so a single file descriptor can report metrics
+for multiple cores.
+
+``<core_id>`` must be a non-negative decimal integer (e.g. ``0``, ``1``,
+``2``, ...). Strings or other non-numeric identifiers are not allowed, so
+that userspace can reliably parse and enumerate cores.
+
+Utilization keys
+----------------
+
+- v4l2-core-usage-time-<core_id>: <uint> ns
+
+  Optional.
+
+  Time in nanoseconds that the hardware core identified by ``<core_id>``
+  spent busy processing work belonging to this file descriptor, cumulative
+  since the file descriptor was created and monotonically increasing.
+
+  Time is measured by the driver, typically from just before the hardware
+  is started to just after the completion interrupt is handled, so it is
+  slightly less precise than a hardware cycle counter but does not require
+  any hardware support.
+
+- v4l2-core-usage-cycles-<core_id>: <uint>
+
+  Optional.
+
+  Number of hardware clock cycles that the core identified by ``<core_id>``
+  spent busy processing work belonging to this file descriptor, cumulative
+  since the file descriptor was created and monotonically increasing.
+
+  This is more precise than ``v4l2-core-usage-time-<core_id>`` but requires
+  the hardware to expose a cycle counter. Cycles must be counted on the main
+  clock of the core, as reported by ``v4l2-maxfreq-<core_id>``.
+
+  Together with ``v4l2-maxfreq-<core_id>``, this lets userspace compute the
+  capacity utilization of the core, see `Computing utilization`_. Drivers
+  reporting this key must also report ``v4l2-maxfreq-<core_id>``.
+
+  This key is only reported once the counter is non-zero, so it is absent
+  until the core has completed work for this file descriptor, even on
+  hardware that supports cycle counting. When the key is absent from a
+  sample but present in a later one, userspace must consider its value to
+  be 0 in the earlier sample. When the key is absent from the latest
+  sample, userspace should fall back to ``v4l2-core-usage-time-<core_id>``.
+
+Frequency keys
+--------------
+
+- v4l2-maxfreq-<core_id>: <uint> Hz
+
+  Optional, but mandatory when ``v4l2-core-usage-cycles-<core_id>`` is
+  reported.
+
+  Maximum operating frequency of the main clock of the core identified by
+  ``<core_id>``. This is the reference capacity of the core when computing
+  utilization from ``v4l2-core-usage-cycles-<core_id>``.
+
+- v4l2-curfreq-<core_id>: <uint> Hz
+
+  Optional.
+
+  Current operating frequency of the main clock of the core identified by
+  ``<core_id>``.
+
+  This is an instantaneous value, sampled when the fdinfo file is read.
+  With dynamic frequency scaling, it may differ from the frequency the core
+  was running at while processing jobs, so it must not be combined with
+  ``v4l2-core-usage-cycles-<core_id>`` or ``v4l2-core-usage-time-<core_id>``
+  deltas to compute utilization. It is provided for informational purposes
+  only.
+
+A core may have several clocks associated with it, but only the one that
+actually clocks the hardware processing engine of the core (its "main
+clock") should be reported through these keys.
+
+Computing utilization
+---------------------
+
+As counters are cumulative, userspace samples them twice and uses the
+difference between both samples. In the formulas below, ``delta_t`` is the
+wall-clock time elapsed between the two samples, ``delta_time`` and
+``delta_cycles`` are the differences of ``v4l2-core-usage-time-<core_id>``
+and ``v4l2-core-usage-cycles-<core_id>``, and ``maxfreq`` is the value of
+``v4l2-maxfreq-<core_id>``. Times are expressed in seconds.
+
+- Busy ratio: ``delta_time / delta_t``
+
+  Fraction of the interval during which the core was processing work for
+  this file descriptor, regardless of the frequency it was running at.
+
+- Capacity utilization: ``delta_cycles / (delta_t * maxfreq)``
+
+  Fraction of the maximum processing capacity of the core used by this file
+  descriptor. As cycles measure the amount of work done, this stays correct
+  when the core frequency changes during the interval: a core busy for the
+  whole interval at half of its maximum frequency reports a busy ratio of
+  100% but a capacity utilization of 50%.
+
+- Average frequency while busy: ``delta_cycles / delta_time``
+
+  Mean frequency of the main clock while the core was processing work for
+  this file descriptor. As ``v4l2-core-usage-time-<core_id>`` includes some
+  driver overhead, this slightly underestimates the actual frequency.
+
+Example output
+==============
+
+::
+
+  v4l2-driver:	hantro-vpu
+  v4l2-client-id:	42
+  v4l2-driver-type:	stateless-decoder
+  v4l2-core-usage-time-0:	123456789 ns
+  v4l2-core-usage-cycles-0:	74000000
+  v4l2-maxfreq-0:		600000000 Hz
+  v4l2-curfreq-0:		600000000 Hz

-- 
2.56.1


